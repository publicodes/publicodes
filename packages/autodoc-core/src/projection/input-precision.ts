import type * as Ast from '../ast'
import { isRecord } from '../record'
import type { LookupCtx } from './types'

// The context panel is projected independently of the open rows. Index only
// the displayed rule's operands. Treat subtrees as immutable until replaced.
const inputs = new WeakMap<
	Ast.RuleDefinition,
	{
		value: Ast.ValueMechanism
		chain: Ast.ChainedMechanism[]
		names: ReadonlySet<string>
	}
>()

function preciseInputs(rule: Ast.RuleDefinition): ReadonlySet<string> {
	const known = inputs.get(rule)
	if (
		known &&
		known.value === rule.value_mechanism &&
		known.chain === rule.chained_mechanisms
	)
		return known.names
	const names = new Set<string>()
	function visit(node: unknown, precise: boolean) {
		if (!isRecord(node)) return
		if (typeof node.kind === 'string') {
			if (node.kind === 'ref') {
				if (
					precise &&
					isRecord(node.parameters) &&
					typeof node.parameters.rule === 'string'
				) {
					names.add(node.parameters.rule)
				}
				return
			}
			if (node.kind !== 'constant' && node.kind !== 'type_def') {
				visit(node.parameters, precise || node.kind === 'abatement')
			}
			return
		}
		// Lists, bindings, binary operands and the branches of a variation.
		for (const child of Object.values(node)) visit(child, precise)
	}
	visit(rule.value_mechanism, false)
	visit(rule.chained_mechanisms, false)
	inputs.set(rule, {
		value: rule.value_mechanism,
		chain: rule.chained_mechanisms,
		names,
	})
	return names
}

// A caller can bind a percentage used in another rule's abatement.
// Keep that rate readable on both context sheets without following references.
export function bindingContext<T extends LookupCtx>(
	ctx: T,
	owner: Ast.RuleDefinition | undefined,
	address: string,
): T {
	const target = ctx.ast[address]?.value_mechanism
	return target?.type === 'number' && target.unit === '%' ?
			{ ...ctx, preciseNumbers: true }
		:	inputContext(ctx, owner, address)
}

// A binding or a default can provide the value even without an external input.
export function inputContext<T extends LookupCtx>(
	ctx: T,
	owner: Ast.RuleDefinition | undefined,
	address: string,
): T {
	if (ctx.preciseNumbers || !owner || !preciseInputs(owner).has(address))
		return ctx
	return { ...ctx, preciseNumbers: true }
}
