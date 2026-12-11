import type * as Ast from '../ast'
import {
	MAKES_NOT_APPLICABLE,
	REPLACE_EXCEPT_IN,
	REPLACE_EXCLUSIVE,
	REPLACE_ONLY_IN,
	REPLACES,
} from './copy'
import { displayName } from './names'
import { pageOf } from './pages'
import type { EquationView, LookupCtx, OperandView, ValueView } from './types'
import { ABSENT } from './value'

export interface RuleReplacementsOptions {
	/** La valeur évaluée de la règle qui déclare ces clauses, ou absente sans évaluation. */
	result?: ValueView
	pages?: ReadonlySet<string>
}

type ClauseKind = 'replaces' | 'makes_not_applicable'

const isClauseInert = (kind: ClauseKind, result: ValueView): boolean => {
	if (result.state === 'absent') return false
	// `eval_tree/replacements.ml` : `remplace` joue dès que la règle est applicable ;
	// `rend non applicable` joue uniquement si sa valeur est vraie.
	if (kind === 'replaces') return result.state === 'not_applicable'
	return !(result.state === 'value' && result.value !== false)
}

const ruleRow = ({
	id,
	gutter,
	address,
	depth,
	inert,
	detail,
	ctx,
}: {
	id: string
	gutter: string
	address: string
	depth: number
	inert: boolean
	detail: EquationView | null
	ctx: LookupCtx
}): OperandView => ({
	id,
	gutter,
	gutterIsMechanism: gutter !== '',
	key: null,
	depth,
	termIsMechanism: false,
	control: null,
	label: displayName(ctx.ast, address),
	value: ABSENT,
	address,
	page: pageOf(ctx, address),
	description: ctx.ast[address]?.description ?? null,
	parameterNote: null,
	detail,
	open: detail !== null,
	fold: null,
	inert,
	folded: false,
	modifier: false,
	applicability: false,
})

const clauseDetails = (
	clause: Ast.ReplaceClause,
	prefix: string,
	inert: boolean,
	ctx: LookupCtx,
): EquationView | null => {
	const rows: OperandView[] = [
		...clause.only_in.map((scope, index) =>
			ruleRow({
				id: `${prefix}.only_in.${index}`,
				gutter: index === 0 ? REPLACE_ONLY_IN : '',
				address: scope,
				depth: 1,
				inert,
				detail: null,
				ctx,
			}),
		),
		...clause.except_in.map((scope, index) =>
			ruleRow({
				id: `${prefix}.except_in.${index}`,
				gutter: index === 0 ? REPLACE_EXCEPT_IN : '',
				address: scope,
				depth: 1,
				inert,
				detail: null,
				ctx,
			}),
		),
		...(clause.exclusive ?
			[
				{
					id: `${prefix}.exclusive`,
					gutter: REPLACE_EXCLUSIVE,
					gutterIsMechanism: true,
					key: null,
					depth: 1,
					termIsMechanism: false,
					control: null,
					label: null,
					value: { state: 'value' as const, value: true, text: 'oui' },
					address: null,
					page: null,
					description: null,
					parameterNote: null,
					detail: null,
					open: false,
					fold: null,
					inert,
					folded: false,
					modifier: false,
					applicability: false,
				},
			]
		:	[]),
	]
	if (rows.length === 0) return null
	return {
		keyword: null,
		inlineTerm: null,
		rows,
		size: rows.length,
		result: ABSENT,
		fold: null,
		contextId: null,
		depth: 1,
		header: null,
	}
}

/** Projects the `remplace` and `rend non applicable` clauses declared on a rule as an equation view. */
export function projectRuleReplacements(
	ast: Ast.PublicodeAST,
	ruleName: string,
	options: RuleReplacementsOptions = {},
): EquationView | null {
	const rule = ast[ruleName]
	if (rule === undefined) return null
	const replaces = rule.replaces ?? []
	const makesNotApplicable = rule.makes_not_applicable ?? []
	if (replaces.length === 0 && makesNotApplicable.length === 0) return null

	const result = options.result ?? ABSENT
	const ctx: LookupCtx = {
		ast,
		trace: undefined,
		context: undefined,
		contextStackId: '',
		pages: options.pages,
	}
	const projectClauses = (
		clauses: readonly Ast.ReplaceClause[],
		kind: ClauseKind,
		keyword: string,
	): OperandView[] => {
		const inert = isClauseInert(kind, result)
		return clauses.map((clause, index) => {
			const id = `${ruleName}#${kind}.${index}`
			return ruleRow({
				id,
				gutter: keyword,
				address: clause.reference,
				depth: 0,
				inert,
				detail: clauseDetails(clause, id, inert, ctx),
				ctx,
			})
		})
	}
	const rows = [
		...projectClauses(replaces, 'replaces', REPLACES),
		...projectClauses(
			makesNotApplicable,
			'makes_not_applicable',
			MAKES_NOT_APPLICABLE,
		),
	]
	return {
		keyword: null,
		inlineTerm: null,
		rows,
		size: rows.length,
		result: ABSENT,
		fold: null,
		contextId: null,
		depth: 0,
		header: null,
	}
}
