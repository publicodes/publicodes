import type * as Ast from '../../ast'
import type { Ctx, MechanismView } from '../types'
import { projectModifiers } from '../chained'
import { finishRow } from '../operand'
import { lookupValue, unitOf } from '../value'

const hasVisibleChain = (node: Ast.ChainedValue): boolean =>
	node.chained_mechanisms.some((m) => m.kind !== 'type_def')

/** `valeur` says what it holds: same mechanism, with its own modifiers. */
export function projectValueMechanism(
	node: Ast.ChainedValue,
	mechanism: Ast.Value,
	ctx: Ctx,
): MechanismView | null {
	const inner = ctx.projectNode(mechanism.parameters, ctx)
	if (!inner) return null
	const result = lookupValue(
		ctx,
		mechanism.id,
		mechanism.type,
		unitOf(mechanism),
	)
	// Un littéral sous `valeur` s'efface seul, mais reste affiché dès que la règle porte une chaîne.
	const innerExpr = mechanism.parameters.value_mechanism
	const operands =
		(
			inner.rows.length === 0 &&
			hasVisibleChain(node) &&
			innerExpr.kind === 'expr'
		) ?
			[
				finishRow(
					ctx.projectExpression(innerExpr.parameters, ctx),
					ctx,
					null,
					null,
				),
			]
		:	inner.rows
	return {
		keyword: inner.keyword,
		inlineTerm: inner.inlineTerm,
		operands,
		modifiers: projectModifiers(node, ctx, result),
		result: result.state === 'absent' ? inner.result : result,
	}
}
