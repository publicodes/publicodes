import type * as Ast from '../ast'
import type { ContextEntryView, LookupCtx, ValueView } from './types'
import { valueOfChain } from './chained'
import { displayName } from './names'
import { pageOf } from './pages'
import { ABSENT, formatSupplied, NOT_DEFINED, unitOf } from './value'

const isDefault = (
	mechanism: Ast.ChainedMechanism,
): mechanism is Ast.DefaultMechanism => mechanism.kind === 'default'

/**
 * The context of the computation: the parameters the evaluation reached, each
 * with the state its value is in, sorted alphabetically so rows stay put when
 * values change.
 */
export function projectContext(
	rule: Ast.RuleDefinition,
	ctx: LookupCtx,
	needed?: readonly string[],
	missing?: readonly string[],
): ContextEntryView[] {
	const addresses = needed !== undefined ? [...needed] : (rule.parameters ?? [])
	// The engine says which of them it found no value for. Without its word, the
	// context we were handed is all we know.
	const unanswered = missing !== undefined ? new Set(missing) : null

	const entries: ContextEntryView[] = addresses.map((address) => {
		const target = ctx.ast[address]
		const supplied = ctx.context?.[address]
		const defaultMechanism = target.chained_mechanisms.find(isDefault)
		const type = target.value_mechanism.type
		const unit = unitOf(target.value_mechanism)
		// le moteur compte comme manquant un paramètre qu'aucune valeur ne fournit, défaut
		// compris : ce que le calcul a lu, lui, est la valeur par défaut
		const isMissing =
			supplied === undefined &&
			defaultMechanism === undefined &&
			(unanswered === null || unanswered.has(address))
		const state: ContextEntryView['state'] =
			isMissing ? 'non renseignée'
			: supplied !== undefined ? 'fournie'
			: defaultMechanism !== undefined ? 'par défaut'
			: 'fournie'
		const value: ValueView = (() => {
			// une valeur qu'on n'a pas : le mot de l'absence tient la place du chiffre
			if (isMissing) return NOT_DEFINED
			// ce que le calcul a lu : la valeur évaluée du paramètre — un `par défaut`, une
			// formule — et, à défaut, celle que le contexte fournit
			const evaluated = valueOfChain(target, ctx, ctx)
			if (evaluated !== null && evaluated.state === 'value') return evaluated
			if (supplied !== undefined)
				return {
					state: 'value',
					value: supplied,
					text: formatSupplied(supplied, type, unit),
				}
			return evaluated ?? ABSENT
		})()
		return {
			name: displayName(ctx.ast, address),
			address,
			type,
			unit,
			state,
			bound: false,
			// la page du paramètre, quand le modèle en déclare une
			page: pageOf(ctx, address),
			value,
		}
	})

	return entries.sort((a, b) => a.name.localeCompare(b.name, 'fr'))
}
