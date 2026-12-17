import type * as Ast from '../../ast'
import { contextInside, valueOfChain } from '../chained'
import { foldLabel, MADE_NOT_APPLICABLE_BY, REPLACED_BY } from '../copy'
import { inputContext } from '../input-precision'
import { displayName } from '../names'
import { finishEquation, finishRow } from '../operand'
import type {
	Ctx,
	EquationView,
	OperandView,
	RawOperand,
	ValueView,
} from '../types'
import { ABSENT, lookupValue, unitOf } from '../value'

interface SiteCandidate {
	rule: string
	keyword: string
	kind: 'not_applicable' | 'replacement'
}

const hasSiteReplacements = (inlined: Ast.InlinedReference): boolean =>
	(inlined.replaced_by?.length ?? 0) > 0 ||
	(inlined.made_not_applicable_by?.length ?? 0) > 0

/**
 * Aplatit les remplacements d'un site dans l'ordre d'évaluation du moteur : les conditions
 * `rend non applicable` d'abord, puis la chaîne de remplacements du plus prioritaire au moins
 * prioritaire.
 */
const collectCandidates = (inlined: Ast.InlinedReference): SiteCandidate[] => {
	const out: SiteCandidate[] = []
	const seen = new Set<string>()
	const push = (rule: string, keyword: string, kind: SiteCandidate['kind']) => {
		const id = `${kind}:${rule}`
		if (seen.has(id)) return
		seen.add(id)
		out.push({ rule, keyword, kind })
	}
	const walk = (
		refs: readonly Ast.InlinedReference[] | undefined,
		keyword: string,
		kind: SiteCandidate['kind'],
	) => {
		for (const ref of refs ?? []) {
			walk(ref.replaced_by, keyword, kind)
			push(ref.rule, keyword, kind)
		}
	}
	walk(inlined.made_not_applicable_by, MADE_NOT_APPLICABLE_BY, 'not_applicable')
	walk(inlined.replaced_by, REPLACED_BY, 'replacement')
	return out
}

/** Valeur évaluée d'une règle, chaîne comprise (`applicable si`, `par défaut`…). */
const valueOfRule = (rule: string, ctx: Ctx): ValueView => {
	const node = ctx.ast[rule]
	if (node === undefined) return ABSENT
	const chain = valueOfChain(node, contextInside(node, ctx), ctx)
	if (chain !== null) return chain
	return lookupValue(
		ctx,
		node.value_mechanism.id,
		node.value_mechanism.type,
		unitOf(node.value_mechanism),
	)
}

/**
 * Le candidat qui a tranché au site, selon la sémantique de `eval_tree/replacements.ml`.
 * `null` si aucun n'a pris effet et que la référence d'origine a servi.
 */
const resolveWinner = (
	candidates: readonly SiteCandidate[],
	ctx: Ctx,
): SiteCandidate | null => {
	for (const candidate of candidates) {
		if (candidate.kind !== 'not_applicable') continue
		const value = valueOfRule(candidate.rule, ctx)
		if (value.state === 'value' && value.value !== false) return candidate
	}
	for (const candidate of candidates) {
		if (candidate.kind !== 'replacement') continue
		const value = valueOfRule(candidate.rule, ctx)
		if (value.state === 'value' || value.state === 'not_defined') {
			return candidate
		}
	}
	return null
}

const siteRow = (
	rule: string,
	keyword: string | null,
	inert: boolean,
	modifier: boolean,
	ctx: Ctx,
): OperandView => {
	const name = displayName(ctx.ast, rule)
	return {
		...finishRow(
			{
				id: null,
				name,
				address: rule,
				description: ctx.ast[rule]?.description ?? null,
				term: name,
				named: null,
				value: valueOfRule(rule, ctx),
				detail: null,
			},
			ctx,
			null,
			keyword,
		),
		inert,
		modifier,
	}
}

/** Accole les remplacements écartés à la fiche de la règle quand aucun n'a joué. */
const withInactiveReplacements = (
	own: EquationView,
	inactive: OperandView[],
	expressionId: string,
	ctx: Ctx,
): EquationView => {
	const rows = [...own.rows, ...inactive]
	const held = rows.filter((row) => row.inert)
	const id = own.fold?.id ?? expressionId
	const expanded =
		ctx.folds[id] ??
		(own.fold?.expanded === true ||
			(held.length > 0 && held.length === rows.length))
	return {
		...own,
		rows: rows.map((row) => ({ ...row, folded: !expanded && row.inert })),
		size: rows.length,
		fold:
			held.length === 0 ?
				null
			:	{
					id,
					count: held.length,
					label: foldLabel(held.length, expanded),
					expanded,
				},
	}
}

const isUnfolded = (expression: Ast.ReferenceExpression, ctx: Ctx): boolean =>
	ctx.expanded.has(expression.id) ||
	(ctx.trace === undefined &&
		ctx.ast[expression.parameters.rule]?.value_mechanism.kind === 'variations')

const projectSite = (
	expression: Ast.ReferenceExpression,
	candidates: readonly SiteCandidate[],
	winner: SiteCandidate | null,
	value: ValueView,
	ctx: Ctx,
): EquationView | null => {
	const inlined = expression.parameters
	const inner: Ctx = { ...ctx, depth: ctx.depth + 1 }
	const evaluated = ctx.trace !== undefined && value.state !== 'absent'

	// Aucun remplacement n'a joué : on ouvre la règle elle-même et on y range les candidats écartés
	if (evaluated && winner === null) {
		const own = ctx.projectExplanation(inlined.rule, inner)
		if (own === null) return null
		const inactive = candidates.map((candidate) =>
			siteRow(candidate.rule, candidate.keyword, true, true, inner),
		)
		return withInactiveReplacements(own, inactive, expression.id, inner)
	}

	const operands = [
		...candidates.map((candidate) =>
			siteRow(
				candidate.rule,
				candidate.keyword,
				winner !== null && candidate !== winner,
				false,
				inner,
			),
		),
		siteRow(inlined.rule, null, winner !== null, false, inner),
	]
	return finishEquation(
		{
			keyword: null,
			inlineTerm: null,
			operands,
			modifiers: [],
			result: value,
		},
		inner,
		expression.id,
	)
}

/**
 * A reference shows the referenced rule's name — relative to the rule being
 * read, which is how the author writes them — and nothing else in the flow.
 */
export function projectRef(
	expression: Ast.ReferenceExpression,
	ctx: Ctx,
): RawOperand {
	const inlined = expression.parameters
	const rule = inlined.rule
	const name = displayName(ctx.ast, rule)
	const hasSite = hasSiteReplacements(inlined)
	const candidates = hasSite ? collectCandidates(inlined) : []
	// Le nœud référencé peut être typé `enum` (ex. `variations`) sans unité : quand un
	// remplacement a gagné, son type et son unité formatent la valeur du site.
	const traced = ctx.trace?.[expression.id]?.[ctx.contextStackId] !== undefined
	const winner = hasSite && traced ? resolveWinner(candidates, ctx) : null
	const target =
		winner?.kind === 'replacement' ?
			(ctx.ast[winner.rule]?.value_mechanism ?? ctx.ast[rule]?.value_mechanism)
		:	ctx.ast[rule]?.value_mechanism
	const unit =
		(target === undefined ? undefined : unitOf(target)) ?? unitOf(expression)
	const type =
		(
			target !== undefined &&
			target.type !== 'enum' &&
			target.type !== 'unknown'
		) ?
			target.type
		:	expression.type
	const input = inputContext(ctx, ctx.ast[ctx.path[0]], rule)
	const value = lookupValue(input, expression.id, type, unit)
	return {
		// Un site avec remplacements porte son propre id comme clé pour ne pas entrer en collision
		// avec la ligne de la règle d'origine ouverte dans sa fiche.
		id: hasSite ? expression.id : null,
		name,
		address: rule,
		description: ctx.ast[rule]?.description ?? null,
		term: name,
		named: null,
		value,
		detail:
			hasSite && isUnfolded(expression, ctx) ?
				projectSite(expression, candidates, winner, value, ctx)
			:	null,
	}
}
