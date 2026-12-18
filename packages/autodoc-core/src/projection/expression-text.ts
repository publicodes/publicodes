import type * as Ast from '../ast'
import { needsParens } from '../binary-expression'
import type { LookupCtx } from './types'
import { formatSupplied } from './value'
import { displayName } from './names'

const OPERATOR_TEXT: Record<Ast.BinaryOperationExpression['kind'], string> = {
	add: '+',
	sub: '\u2212',
	mul: '×',
	div: '÷',
	pow: '^',
	gt: '>',
	lt: '<',
	gteq: '≥',
	lteq: '≤',
	eq: '=',
	noteq: '≠',
	and: 'et',
	or: 'ou',
	max: 'max',
	min: 'min',
}

const constantText = (
	ctx: LookupCtx,
	parameters: NonNullable<Ast.ConstantExpression['parameters']>,
): string => {
	switch (parameters.kind) {
		case 'const_boolean':
			return parameters.value ? 'oui' : 'non'
		case 'const_text':
			return `« ${parameters.value} »`
		case 'const_date':
			return parameters.value
		case 'const_number':
			return formatSupplied(
				parameters.value,
				'number',
				parameters.unit,
				ctx.preciseNumbers,
			)
		default:
			return parameters satisfies never
	}
}

/**
 * An expression written as notation: the author's own rule names, the operator
 * glyphs, and parentheses only where precedence needs them. Used wherever an
 * expression has to be shown rather than computed — a condition, a consequence.
 */
export function expressionText(
	ctx: LookupCtx,
	expression: Ast.Expression,
): string {
	switch (expression.kind) {
		case 'constant':
			return expression.parameters ?
					constantText(ctx, expression.parameters)
				:	''
		case 'ref':
			return displayName(ctx.ast, expression.parameters.rule)
		case 'neg':
			return `\u2212${expressionText(ctx, expression.parameters)}`
		default: {
			const { left, right } = expression.parameters
			const leftText = expressionText(ctx, left)
			const rightText = expressionText(ctx, right)
			const leftOut =
				needsParens(expression.kind, left.kind, 'left') ?
					`(${leftText})`
				:	leftText
			const rightOut =
				needsParens(expression.kind, right.kind, 'right') ?
					`(${rightText})`
				:	rightText
			return `${leftOut} ${OPERATOR_TEXT[expression.kind]} ${rightOut}`
		}
	}
}
