import { formatValue, type FormatType } from '../format-value'
import type { TraceValue } from '../trace'
import { NotApplicable, NotDefined } from '../trace'
import type { LookupCtx, ValueView } from './types'

export const ABSENT: ValueView = { state: 'absent', value: null, text: null }

/** Ce qu'une valeur qui n'en a pas écrit : le mot du langage, à la place du chiffre. */
export const NOT_DEFINED: ValueView = {
	state: 'not_defined',
	value: NotDefined,
	text: 'non défini',
}

export const textOf = (value: ValueView): string | null =>
	value.state === 'absent' ? null : value.text

/**
 * The unit a node carries, when it has one to show. `aucune` is the language's word for a
 * number that is not measured — not a unit to print.
 */
export const unitOf = (node: {
	type: string
	unit?: string
}): string | undefined => {
	if (node.type !== 'number') return undefined
	return node.unit === undefined || node.unit === 'aucune' ?
			undefined
		:	node.unit
}

const formatTypeOf = (type: string, unit?: string): FormatType => {
	if (type === 'number') return { type: 'number', unit }
	if (type === 'boolean' || type === 'date') return { type }
	return { type: 'text' }
}

const precise = new Intl.NumberFormat('fr-FR', { maximumSignificantDigits: 17 })

export const formatSupplied = (
	value: TraceValue,
	type: string,
	unit?: string,
	preciseNumbers = false,
): string => {
	if (preciseNumbers && typeof value === 'number') {
		const text = precise.format(value)
		return unit && unit !== 'aucune' ? `${text} ${unit}` : text
	}
	return formatValue(value, formatTypeOf(type, unit))
}

// A supplied value and its traced occurrences share the same precision,
// even when the local rate comes from another parameter.
export const preciseValue = (ctx: LookupCtx, unit?: string) =>
	ctx.preciseNumbers || (unit === '%' && ctx.contextStackId !== '')

/**
 * The value the evaluation left at a node, read from the trace at the node's
 * own id and the current context stack. Never computed, only read.
 */
export function lookupValue(
	ctx: LookupCtx,
	id: string,
	type: string,
	unit?: string,
): ValueView {
	const byStack = ctx.trace?.[id]
	if (!byStack) return ABSENT
	const value = byStack[ctx.contextStackId]
	if (value === undefined) return ABSENT
	return valueView(value, type, unit, preciseValue(ctx, unit))
}

// Local bindings can supply either sentinel as well as a regular input.
export function valueView(
	value: TraceValue,
	type: string,
	unit?: string,
	preciseNumbers = false,
): ValueView {
	if (value === NotDefined) return NOT_DEFINED
	if (value === NotApplicable)
		return { state: 'not_applicable', value, text: 'non applicable' }
	return {
		state: 'value',
		value,
		text: formatSupplied(value, type, unit, preciseNumbers),
	}
}
