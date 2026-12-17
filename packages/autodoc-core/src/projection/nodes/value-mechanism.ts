import type * as Ast from '../../ast'
import type { Ctx, MechanismView } from '../types'
import { hasVisibleChain, projectModifiers, unwrapValue } from '../chained'
import { finishRow } from '../operand'
import { lookupValue, unitOf } from '../value'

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
	let operands = inner.rows
	if (!operands.length && hasVisibleChain(node)) {
		const innerExpr = unwrapValue(mechanism.parameters).value_mechanism
		if (innerExpr.kind === 'expr')
			operands = [
				finishRow(
					ctx.projectExpression(innerExpr.parameters, ctx),
					ctx,
					null,
					null,
				),
			]
	}
	return {
		keyword: inner.keyword,
		inlineTerm: inner.inlineTerm,
		operands,
		modifiers: projectModifiers(node, ctx, result),
		result: result.state === 'absent' ? inner.result : result,
	}
}
