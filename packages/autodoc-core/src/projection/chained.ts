import type * as Ast from '../ast'
import type { TraceValue } from '../trace'
import type {
	Ctx,
	EquationView,
	LookupCtx,
	MechanismView,
	OperandView,
	ValueView,
} from './types'
import { finishEquation, finishRow, projectOperand } from './operand'
import { CONTEXT_VALUE } from './copy'
import {
	ABSENT,
	lookupValue,
	valueView,
	unitOf,
	formatSupplied,
	preciseValue,
} from './value'
import { bindingContext } from './input-precision'
import { displayName } from './names'
import { pageOf } from './pages'

/** A sheet prints lines or a context table; this is the mechanism behind neither. */
const NO_MECHANISM: MechanismView = {
	keyword: null,
	inlineTerm: null,
	operands: [],
	modifiers: [],
	result: ABSENT,
}

const KEYWORDS = {
	default: 'par défaut',
	ceiling: 'plafond',
	floor: 'plancher',
	abatement: 'abattement',
	round_up: 'arrondi au supérieur',
	round_down: 'arrondi à l’inférieur',
	round_nearest: 'arrondi',
	applicable_if: 'applicable si',
	not_applicable_if: 'non applicable si',
	context: 'contexte',
} as const

type ModifierKind = keyof typeof KEYWORDS

/**
 * The order the compiler applies the chainable mechanisms in, outermost first.
 * `shared_ast.ml` declares the variants in this order and sorts by it before folding
 * (`unfold_chainable_mechanism`), so the node that carries a rule's value is the first
 * mechanism here the engine recorded. The AST lists them as the author wrote them,
 * which says nothing about the nesting.
 */
const OUTERMOST_FIRST: readonly Ast.ChainedMechanism['kind'][] = [
	'context',
	'applicable_if',
	'not_applicable_if',
	'type_def',
	'default',
	'ceiling',
	'floor',
	'round_up',
	'round_down',
	'round_nearest',
	'abatement',
]

const outermostFirst = (a: Ast.ChainedMechanism, b: Ast.ChainedMechanism) =>
	OUTERMOST_FIRST.indexOf(a.kind) - OUTERMOST_FIRST.indexOf(b.kind)

/**
 * What the evaluation of a chain says it is worth: the value of the outermost of its
 * mechanisms, or nothing when the engine recorded none of them.
 */
export function valueOfChain(
	node: Ast.ChainedValue,
	/** Where the engine wrote the chain's own value. */
	ctx: LookupCtx,
	/** Where it wrote what a `contexte` binds: one stack up, at the caller's side. */
	outside: LookupCtx,
	target?: Ast.ValueMechanism,
): ValueView | null {
	const mechanisms = [...node.chained_mechanisms].sort(outermostFirst)
	for (const mechanism of mechanisms) {
		const where = mechanism.kind === 'context' ? outside : ctx
		const value = lookupValue(
			where,
			mechanism.id,
			(target ?? mechanism).type,
			unitOf(target ?? mechanism),
		)
		if (value.state !== 'absent') return value
	}
	return null
}

// A type declaration has no result of its own in the trace.
const modifiesValue = (m: Ast.ChainedMechanism) => m.kind !== 'type_def'

export const hasVisibleChain = (node: Ast.ChainedValue): boolean =>
	node.chained_mechanisms.some(modifiesValue)

// Nested `valeur` wrappers are transparent only up to the first real modifier.
export function unwrapValue(node: Ast.ChainedValue): Ast.ChainedValue {
	while (node.value_mechanism.kind === 'value' && !hasVisibleChain(node))
		node = node.value_mechanism.parameters
	return node
}

// A bare operand may fall back to its expression. If it is modified,
// only its outermost trace can confirm the applied rate or amount.
function finalModifier(node: Ast.ChainedValue) {
	return unwrapValue(node)
		.chained_mechanisms.filter(modifiesValue)
		.sort(outermostFirst)[0]
}

function modifiedValue(
	node: Ast.ChainedValue,
	ctx: LookupCtx,
	target?: Ast.ValueMechanism,
): ValueView | null {
	const outer = finalModifier(node)
	if (!outer) return null
	return lookupValue(
		ctx,
		outer.id,
		(target ?? outer).type,
		unitOf(target ?? outer),
	)
}

// Bindings are evaluated at the caller's stack. This includes the result
// of a nested context, even though its body uses a different stack.
export function bindingValue(
	node: Ast.ChainedValue,
	caller: LookupCtx,
	target = node.value_mechanism,
): ValueView {
	const adjusted = modifiedValue(node, caller, target)
	if (adjusted !== null) return adjusted
	const value = node.value_mechanism
	const read = lookupValue(caller, value.id, target.type, unitOf(target))
	if (read.state !== 'absent') return read
	if (value.kind === 'value')
		return bindingValue(value.parameters, caller, target)
	if (value.kind === 'expr')
		return lookupValue(caller, value.parameters.id, target.type, unitOf(target))
	return read
}

// A missing result leaves no figure to click. Keep the detail reachable
// through the term, including for a literal with a floor or ceiling.
function withResult(
	row: OperandView,
	value: ValueView,
	label: string | null,
): OperandView {
	return {
		...row,
		value,
		label,
		control: value.state === 'absent' && row.control ? 'term' : row.control,
	}
}

/**
 * What a `contexte` mechanism binds, as the lines a reader already knows: one per bound
 * rule, named after that rule, worth what the binding is worth, opening onto the
 * computation that produced it. They are built like any other line, because that is what
 * they are — the same click, the same sheet, the same mark beside the name.
 */
export function boundRows(
	mechanism: Ast.ContextMechanism,
	caller: Ctx,
): OperandView[] {
	return Object.entries(mechanism.parameters).map(([address, bound]) => {
		const target = caller.ast[address]?.value_mechanism ?? bound.value_mechanism
		// la ligne de la liaison décide de ce qu'elle ouvre : une constante n'ouvre rien
		const input = bindingContext(caller, caller.ast[caller.path[0]], address)
		const row = projectOperand(bound, input, null, null)
		const given = bindingValue(bound, input, target)
		const value =
			given.state === 'absent' && !finalModifier(bound) ? row.value : given
		return {
			...withResult(row, value, displayName(caller.ast, address)),
			// la ligne se nomme comme la règle liée, non comme l'expression qui la calcule
			termIsMechanism: false,
			named: null,
			address,
			// et sa page, quand elle en a une : la flèche mène où le nom mène ailleurs
			page: pageOf(caller, address),
			// la valeur vient du modèle, pas du lecteur : pas de marque de paramètre — la ligne
			// qui nomme le contexte dit déjà d'où elle vient
			description: caller.ast[address]?.description ?? null,
		}
	})
}

/**
 * The row a `contexte` mechanism gets, like any other chained mechanism: its own word
 * in the gutter, and the values it binds underneath — as the page prints a context.
 * The reader is not offered to hide it: what a rule is evaluated against is not an
 * explanation to fold away, so the line carries no control and the sheet is always
 * printed.
 */
export function contextModifier(
	node: Ast.ChainedValue,
	under: Ctx,
	caller: Ctx,
): OperandView | null {
	const mechanism = contextOf(node)
	if (mechanism === undefined) return null
	// la feuille du contexte est une équation comme une autre : ses lignes sont ce qu'il lie,
	// nommées par un seul mot — ce qu'une ligne vaut. Le mot du mécanisme est sur sa ligne
	const sheet: EquationView = {
		...finishEquation(
			{ ...NO_MECHANISM, operands: boundRows(mechanism, caller) },
			{ ...under, depth: under.depth + 1 },
			mechanism.id,
		),
		header: CONTEXT_VALUE,
	}
	const row = finishRow(
		{
			id: mechanism.id,
			name: null,
			address: null,
			description: null,
			term: null,
			named: null,
			value: ABSENT,
			detail: sheet,
		},
		under,
		null,
		KEYWORDS.context,
	)
	return {
		...row,
		key: null,
		control: null,
		detail: sheet,
		open: true,
		modifier: true,
	}
}

// A numeric declaration can carry the unit of an enum-valued variation,
// even when one or more `valeur` wrappers separate it from the trace.
function abatementSource(node: Ast.ChainedValue) {
	let declaration: Ast.ChainedMechanism | undefined
	for (;;) {
		declaration ??= node.chained_mechanisms.find(
			(m) => m.kind === 'type_def' && m.type === 'number',
		)
		const mechanism = node.value_mechanism
		if (mechanism.kind !== 'value') return { mechanism, declaration }
		node = mechanism.parameters
	}
}

// A sum can contain a capped term. Its written formula omits that cap,
// so show the traced deduction and leave the computation one click away.
function deductionRow(
	node: Ast.ChainedValue,
	row: OperandView,
	ctx: LookupCtx,
): OperandView {
	const { mechanism, declaration } = abatementSource(node)
	const compound = mechanism.kind !== 'expr'
	// A local context can trace an enum. Read its final result (even if
	// absent), but use the numeric declaration for the display unit.
	const source = finalModifier(node) ?? (compound ? mechanism : null)
	if (!source) {
		// A named variation can carry its unit only on the declaration.
		// Keep the reference and the value already selected for this call.
		const unit = declaration && unitOf(declaration)
		const number = row.value.value
		if (!unit || typeof number !== 'number') return row
		return {
			...row,
			value: valueView(number, 'number', unit, preciseValue(ctx, unit)),
		}
	}
	const display = declaration ?? source
	const value = lookupValue(ctx, source.id, display.type, unitOf(display))
	const label =
		row.control && (compound || value.state === 'absent') ? 'détail' : row.label
	return withResult(row, value, label)
}

/**
 * Modifiers change a value rather than compose one, so they hang under the value
 * they change, keyword first, marked taken effect or not.
 */
export function projectModifiers(
	node: Ast.ChainedValue,
	ctx: Ctx,
	result: ValueView,
): OperandView[] {
	const modifiers: OperandView[] = []
	// A deduction precedes rounding and bounds, regardless of source order.
	const chain = node.chained_mechanisms
	const hasAbatement = chain.some((m) => m.kind === 'abatement')
	const ordered =
		hasAbatement ?
			[...chain].sort(
				(a, b) =>
					OUTERMOST_FIRST.indexOf(b.kind) - OUTERMOST_FIRST.indexOf(a.kind),
			)
		:	chain
	for (const mechanism of ordered) {
		switch (mechanism.kind) {
			case 'abatement':
			case 'default':
			case 'ceiling':
			case 'floor':
			case 'round_up':
			case 'round_down':
			case 'round_nearest':
			case 'applicable_if':
			case 'not_applicable_if': {
				// What the modifier applies is written — a condition, a ceiling, an
				// arrondi — so its row shows the author's text, the trace's value
				// when there is one, and opens onto the argument's computation.
				const deduction = mechanism.kind === 'abatement'
				const input = deduction ? { ...ctx, preciseNumbers: true } : ctx
				const argument = projectOperand(
					mechanism.parameters,
					input,
					null,
					KEYWORDS[mechanism.kind],
				)
				// `par défaut` prend effet quand rien n'a été fourni pour la règle : le moteur
				// ne trace pas la valeur d'une expression de défaut, donc l'égalité des chiffres
				// ne suffit pas à le dire
				const rule = ctx.path[ctx.path.length - 1]
				const supplied = rule === undefined ? undefined : ctx.context?.[rule]
				// Compare a bound with its own trace entry, after any deduction.
				const bound = mechanism.kind === 'floor' || mechanism.kind === 'ceiling'
				const output =
					bound ?
						lookupValue(ctx, mechanism.id, mechanism.type, unitOf(mechanism))
					:	ABSENT
				const applied =
					(
						bound &&
						output.state === 'value' &&
						argument.value.state === 'value'
					) ?
						argument.value.value === output.value
					:	decided(
							mechanism.kind,
							argument.value,
							result,
							supplied === undefined,
						)
				modifiers.push({
					...(deduction ?
						deductionRow(mechanism.parameters, argument, input)
					:	argument),
					inert: !applied,
					modifier: true,
					applicability:
						mechanism.kind === 'applicable_if' ||
						mechanism.kind === 'not_applicable_if',
				})
				break
			}
			case 'context':
			case 'type_def':
				break
			default:
				mechanism satisfies never
		}
	}
	return modifiers
}

function abatementBase(node: Ast.ChainedValue, view: MechanismView, ctx: Ctx) {
	const { mechanism, declaration } = abatementSource(node)
	const inner =
		node.value_mechanism.kind === 'value' ?
			node.value_mechanism.parameters
		:	null
	const adjusted = inner && modifiedValue(inner, ctx)
	if (
		!adjusted &&
		mechanism.kind === 'expr' &&
		mechanism.parameters.kind === 'ref'
	)
		return view.inlineTerm
	const value = adjusted ?? view.result
	if (value.state !== 'value') return null
	const unit = declaration && unitOf(declaration)
	return unit && typeof value.value === 'number' ?
			formatSupplied(value.value, 'number', unit, preciseValue(ctx, unit))
		:	value.text
}

// Keep a folded expression from attributing its reduced value to the input.
export function adjustedTerm(
	view: MechanismView,
	node: Ast.ChainedValue,
	ctx: Ctx,
	bound: boolean,
): string | null {
	if (view.inlineTerm === null) return null
	const abatement = node.chained_mechanisms.find((m) => m.kind === 'abatement')
	// A later bound can wrap the deduction under `valeur`. Keep the deduction
	// visible without implying that it alone accounts for the final result.
	const nested =
		node.value_mechanism.kind === 'value' &&
		(bound || view.modifiers.length > 0)
	if (!abatement && !nested) return view.inlineTerm
	const rows = abatement ? view.modifiers : [...view.operands].reverse()
	const deduction = rows.find((row) => row.gutter === KEYWORDS.abatement)
	if (!deduction) return view.inlineTerm
	const named =
		abatement &&
		deduction.address !== null &&
		!finalModifier(abatement.parameters)
	const amount =
		named ? deduction.label
		: deduction.value.state === 'value' ? deduction.value.text
		: null
	let base = ''
	if (abatement && !bound && view.modifiers.length === 1) {
		const initial = abatementBase(node, view, ctx)
		if (initial) base = initial + ' '
	}
	return `${base}apr\u00e8s abattement${amount ? ` de ${amount}` : ''}`
}

/**
 * Whether the modifier decided the value it hangs under. `applicable si` and
 * `non applicable si` only decide when they block the rule; `par défaut` and
 * the caps are the ones in force when the result is theirs; an arrondi is part
 * of the computation, not a term that may do nothing.
 */
function decided(
	kind: ModifierKind,
	argument: ValueView,
	result: ValueView,
	/** Rien n'a été fourni pour la règle : un `par défaut` est alors ce qui est calculé. */
	nothingSupplied: boolean,
): boolean {
	switch (kind) {
		case 'applicable_if':
			return !(argument.state === 'value' && Boolean(argument.value))
		case 'not_applicable_if':
			return argument.state === 'value' && Boolean(argument.value)
		case 'round_up':
		case 'round_down':
		case 'round_nearest':
		case 'abatement':
		case 'context':
			return true
		default:
			// un littéral se lit : s'il vaut le résultat, c'est lui qui l'a donné. Une
			// expression de défaut, elle, n'est pas tracée : c'est le contexte qui répond
			return argument.state === 'value' && result.state === 'value' ?
					argument.text === result.text
				:	nothingSupplied
	}
}

/**
 * The `contexte` mechanism of a node, when it has one.
 */
export function contextOf(
	node: Ast.ChainedValue,
): Ast.ContextMechanism | undefined {
	return node.chained_mechanisms.find(
		(mechanism) => mechanism.kind === 'context',
	)
}

// A binding shadows the caller even when the trace is incomplete.
// Its input row must not claim that the user left it unanswered.
export function withBindings(
	ctx: Ctx,
	bindings: readonly { address: string; value: ValueView }[],
): Ctx {
	const context: Record<string, TraceValue> = { ...ctx.context }
	const untracedBindings = new Set(ctx.untracedBindings)
	for (const { address, value } of bindings) {
		if (value.value === null) {
			delete context[address]
			untracedBindings.add(address)
		} else {
			context[address] = value.value
			untracedBindings.delete(address)
		}
	}
	return { ...ctx, context, untracedBindings }
}

/**
 * The context the engine evaluates a chain's value under. A `contexte` mechanism
 * pushes a stack of its own — the caller's, then the mechanism's own id, exactly as
 * the compiler writes it — so everything under the mechanism is traced there. The
 * values it binds are the exception: they are written on the caller's side.
 */
export function contextInside(node: Ast.ChainedValue, ctx: Ctx): Ctx {
	const context = contextOf(node)
	if (context === undefined) return ctx
	const bindings = Object.entries(context.parameters).map(
		([address, value]) => ({
			address,
			value: bindingValue(value, ctx),
		}),
	)
	return {
		...withBindings(ctx, bindings),
		contextStackId: `${ctx.contextStackId}-${context.id}`,
	}
}
