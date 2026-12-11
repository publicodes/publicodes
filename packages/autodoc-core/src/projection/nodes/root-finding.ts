import type * as Ast from '../../ast'
import { NotApplicable, NotDefined } from '../../trace'
import type { Ctx, MechanismView, OperandView, ValueView } from '../types'
import { projectModifiers } from '../chained'
import { MECHANISM_NAMES } from '../mechanism-name'
import { displayName } from '../names'
import { pageOf } from '../pages'
import {
	ABSENT,
	formatSupplied,
	lookupValue,
	NOT_DEFINED,
	unitOf,
} from '../value'

const isSupplied = (value: unknown): value is string | number | boolean =>
	value !== undefined && value !== NotDefined && value !== NotApplicable

const candidateValue = (candidate: string, ctx: Ctx): ValueView => {
	const given = ctx.context?.[candidate]
	if (isSupplied(given)) {
		const target = ctx.ast[candidate]
		return {
			state: 'value',
			value: given,
			text: formatSupplied(
				given,
				target?.value_mechanism.type ?? 'unknown',
				target === undefined ? undefined : unitOf(target),
			),
		}
	}
	return ctx.trace === undefined ? ABSENT : NOT_DEFINED
}

/**
 * `inversion numérique` solves the rule from the first supplied candidate in `with`.
 * Candidate rows link to their own page without opening inline, since inverting
 * loops back through the rule being explained.
 */
export function projectRootFinding(
	node: Ast.ChainedValue,
	mechanism: Ast.RootFindingMechanism,
	ctx: Ctx,
): MechanismView {
	const result = lookupValue(
		ctx,
		mechanism.id,
		mechanism.type,
		unitOf(mechanism),
	)
	const rule = ctx.path[ctx.path.length - 1]
	const directInput = rule !== undefined && isSupplied(ctx.context?.[rule])
	const winner =
		!directInput && result.state === 'value' ?
			(mechanism.parameters.with.find((candidate) =>
				isSupplied(ctx.context?.[candidate]),
			) ?? null)
		:	null

	const operands: OperandView[] = mechanism.parameters.with.map(
		(candidate, index) => ({
			id: `${mechanism.id}-${index}`,
			gutter: MECHANISM_NAMES.root_finding,
			gutterIsMechanism: true,
			key: null,
			depth: ctx.depth,
			termIsMechanism: false,
			control: null,
			label: displayName(ctx.ast, candidate),
			value: candidateValue(candidate, ctx),
			address: candidate,
			page: pageOf(ctx, candidate),
			description: ctx.ast[candidate]?.description ?? null,
			parameterNote: null,
			detail: null,
			open: false,
			fold: null,
			inert: winner !== candidate,
			folded: false,
			modifier: false,
			applicability: false,
		}),
	)

	return {
		keyword: MECHANISM_NAMES.root_finding,
		inlineTerm: null,
		operands,
		modifiers: projectModifiers(node, ctx, result),
		result,
	}
}
