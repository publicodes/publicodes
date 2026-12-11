/** Le bloc du contexte : le fil des contextes et les paramètres que le calcul a lus. */
import { afterEach, describe, expect, it } from 'vitest'
import { cleanup, fireEvent, render, screen } from '@testing-library/react'
import type {
	CompiledModule,
	ContextBlockView,
	OperandView,
	TraceValue,
} from '@publicodes/autodoc-core'
import type { PublicodeAST } from '@publicodes/autodoc-core/ast'
import { useState } from 'react'
import { RuleContext } from '../blocks/RuleContext'
import { RulePage } from '../blocks/RulePage'
import { Autodoc, type AutodocLinkProps } from '../components/AutodocContext'

/** Un hôte qui écrit ses liens : ancre, ou bouton qui garde la règle dans son état. */
const linkTo =
	(href: (rule: string, stack: string) => string) =>
	({ rule, stack, className, children }: AutodocLinkProps) => (
		<a className={className} href={href(rule, stack)}>
			{children}
		</a>
	)

afterEach(cleanup)

const row = (
	name: string,
	text: string | null,
	overrides: Partial<OperandView> = {},
): OperandView => ({
	id: name,
	gutter: '',
	gutterIsMechanism: false,
	key: null,
	depth: 0,
	termIsMechanism: false,
	control: null,
	label: name,
	value:
		text === null ?
			{ state: 'absent' as const, value: null, text: null }
		:	{ state: 'value' as const, value: 1, text },
	address: name,
	page: null,
	description: null,
	parameterNote: null,
	detail: null,
	open: false,
	fold: null,
	inert: false,
	folded: false,
	modifier: false,
	applicability: false,
	...overrides,
})

/** La fiche que la ligne `contexte` ouvre : les paramètres lus. */
const sheet = (rows: OperandView[]) => ({
	keyword: null,
	inlineTerm: null,
	head: null,
	rows,
	size: rows.length,
	result: { state: 'absent' as const, value: null, text: null },
	fold: null,
	contextId: null,
	depth: 1,
	header: 'valeur du paramètre',
})

/** La ligne du bloc : le mot `contexte`, sa fiche, et le pli. */
const line = (rows: OperandView[], fold: OperandView['fold'] = null) =>
	row('context-header', null, {
		gutter: 'contexte',
		gutterIsMechanism: true,
		detail: sheet(rows),
		open: true,
		fold,
	})

const view = (overrides: Partial<ContextBlockView> = {}): ContextBlockView => ({
	crumbs: [{ name: 'Revenu net', rule: 'revenu net', stack: '' }],
	entries: [
		{
			name: 'TJM',
			address: 'TJM',
			type: 'number',
			unit: '€/jour',
			state: 'fournie',
			bound: false,
			page: null,
			value: { state: 'value', value: 600, text: '600 €/jour' },
		},
	],
	equation: {
		keyword: null,
		inlineTerm: null,
		rows: [line([row('TJM', '600 €/jour', { depth: 1 })])],
		size: 1,
		result: { state: 'absent', value: null, text: null },
		fold: null,
		contextId: null,
		depth: 0,
		header: null,
	},
	...overrides,
})

describe('RuleContext', () => {
	it('names the block, and the parameters the computation used', () => {
		render(<RuleContext view={view()} />)
		expect(
			screen.getByRole('heading', { name: 'Contexte du calcul' }),
		).toBeTruthy()
		expect(screen.getByText('TJM')).toBeTruthy()
		expect(screen.getByText('600 €/jour')).toBeTruthy()
	})

	it('reads as the sheet a `contexte` opens: its two words, then the parameters below', () => {
		const { container } = render(<RuleContext view={view()} />)
		const words = Array.from(
			container.querySelectorAll('.publicodes-row__label--word'),
		).map((word) => word.textContent)
		expect(words).toEqual(['contexte', 'valeur du paramètre'])
		expect(
			container.querySelector('.publicodes-detail[data-table]'),
		).not.toBeNull()
		// une fiche qu'aucun clic n'ouvre est là d'emblée : elle ne se déplie pas au chargement
		expect(
			container.querySelector('.publicodes-detail[data-static]'),
		).not.toBeNull()
	})

	it('leads to a parameter’s page, when the model gives it one', () => {
		render(
			<Autodoc Link={linkTo((rule) => `#/${rule}`)}>
				<RuleContext
					view={view({
						equation: {
							...view().equation,
							rows: [
								line([
									row('TJM', '600 €/jour', {
										depth: 1,
										page: { address: 'TJM', name: 'TJM' },
									}),
								]),
							],
						},
					})}
				/>
			</Autodoc>,
		)
		expect(
			screen
				.getByRole('link', { name: 'Ouvrir la page de TJM' })
				.getAttribute('href'),
		).toBe('#/TJM')
	})

	it('says nothing of the trail when the page is read in the model’s own context', () => {
		const { container } = render(<RuleContext view={view()} />)
		expect(container.querySelector('.publicodes-context-crumbs')).toBeNull()
	})

	it('trails the stacked contexts and leads back to the base one', () => {
		render(
			<Autodoc Link={linkTo((rule, stack) => `#/${rule}?ctx=${stack}`)}>
				<RuleContext
					view={view({
						crumbs: [
							{ name: 'Revenu net', rule: 'revenu net', stack: '' },
							{ name: 'TJM doublé', rule: 'revenu net', stack: '-ctx' },
						],
					})}
				/>
			</Autodoc>,
		)
		const back = screen.getByRole('link', { name: 'Revenu net' })
		expect(back.getAttribute('href')).toBe('#/revenu net?ctx=')
		// le dernier cran est celui de la page : il n'y a pas d'où revenir
		expect(screen.getByText('TJM doublé').getAttribute('aria-current')).toBe(
			'page',
		)
	})

	it('explains a value a context decided rather than the reader', () => {
		render(
			<RuleContext
				view={view({
					equation: {
						...view().equation,
						rows: [
							line([
								row('TJM', '1 200 €/jour', {
									depth: 1,
									parameterNote: 'Valeur liée par le contexte du calcul.',
								}),
							]),
						],
					},
				})}
			/>,
		)
		// la phrase vit sur le mot de la ligne, pas sur le chiffre
		expect(
			document.querySelectorAll(
				'[title="Valeur liée par le contexte du calcul."]',
			).length,
		).toBeGreaterThan(0)
	})

	it('holds back the parameters the computation did not take from the reader', () => {
		render(
			<RuleContext
				view={view({
					equation: {
						...view().equation,
						rows: [
							line([row('TJM', '600 €/jour', { depth: 1 })], {
								id: 'net#context',
								count: 2,
								label: 'Afficher 2 paramètres sans valeur fournie',
								expanded: false,
							}),
						],
					},
				})}
			/>,
		)
		const fold = screen.getByRole('button', {
			name: 'Afficher 2 paramètres sans valeur fournie',
		})
		expect(fold.querySelector('.publicodes-fold__count')?.textContent).toBe('2')
	})

	it('renders nothing when there is no context to tell', () => {
		const { container } = render(
			<RuleContext
				view={{
					...view(),
					equation: { ...view().equation, rows: [line([])] },
				}}
			/>,
		)
		expect(container.querySelector('.publicodes-rule-context')).toBeNull()
	})
})

describe('editable context in RuleContext', () => {
	const pos = {
		file: 'test.publicodes',
		start: { index: 0, line: 1, column: 1 },
		end: { index: 1, line: 1, column: 2 },
	}
	const editableAst = {
		net: {
			type: 'number',
			unit: '€',
			id: 'net',
			position: pos,
			title: 'Net',
			parameters: ['tjm', 'jours', 'actif', 'debut', 'statut'],
			value_mechanism: {
				kind: 'expr',
				id: 'net',
				type: 'number',
				unit: '€',
				position: pos,
				parameters: {
					kind: 'ref',
					id: 'r-tjm',
					type: 'number',
					unit: '€',
					position: pos,
					parameters: { rule: 'tjm' },
				},
			},
			chained_mechanisms: [],
		},
		autre: {
			type: 'number',
			unit: '€',
			id: 'autre',
			position: pos,
			title: 'Autre',
			parameters: ['tjm'],
			value_mechanism: {
				kind: 'expr',
				id: 'autre',
				type: 'number',
				unit: '€',
				position: pos,
				parameters: {
					kind: 'ref',
					id: 'r-tjm-2',
					type: 'number',
					unit: '€',
					position: pos,
					parameters: { rule: 'tjm' },
				},
			},
			chained_mechanisms: [],
		},
		tjm: {
			type: 'number',
			unit: '€/jour',
			id: 'tjm',
			position: pos,
			title: 'TJM',
			parameters: [],
			value_mechanism: {
				kind: 'not_defined',
				id: 'tjm',
				type: 'number',
				unit: '€/jour',
				position: pos,
			},
			chained_mechanisms: [],
		},
		jours: {
			type: 'number',
			unit: 'jour',
			id: 'jours',
			position: pos,
			title: 'Jours',
			parameters: [],
			value_mechanism: {
				kind: 'not_defined',
				id: 'jours',
				type: 'number',
				unit: 'jour',
				position: pos,
			},
			chained_mechanisms: [
				{
					kind: 'default',
					id: 'jours.default',
					type: 'number',
					unit: 'jour',
					position: pos,
					parameters: {
						value_mechanism: {
							kind: 'expr',
							id: 'jours.default.expr',
							type: 'number',
							unit: 'jour',
							position: pos,
							parameters: {
								kind: 'constant',
								id: 'jours.default.c',
								type: 'number',
								unit: 'jour',
								position: pos,
								parameters: { kind: 'const_number', value: 21, unit: 'jour' },
							},
						},
						chained_mechanisms: [],
					},
				},
			],
		},
		actif: {
			type: 'boolean',
			id: 'actif',
			position: pos,
			title: 'Actif',
			parameters: [],
			value_mechanism: {
				kind: 'not_defined',
				id: 'actif',
				type: 'boolean',
				position: pos,
			},
			chained_mechanisms: [
				{
					kind: 'default',
					id: 'actif.default',
					type: 'boolean',
					position: pos,
					parameters: {
						value_mechanism: {
							kind: 'expr',
							id: 'actif.default.expr',
							type: 'boolean',
							position: pos,
							parameters: {
								kind: 'constant',
								id: 'actif.default.c',
								type: 'boolean',
								position: pos,
								parameters: { kind: 'const_boolean', value: false },
							},
						},
						chained_mechanisms: [],
					},
				},
			],
		},
		debut: {
			type: 'date',
			id: 'debut',
			position: pos,
			title: 'Début',
			parameters: [],
			value_mechanism: {
				kind: 'not_defined',
				id: 'debut',
				type: 'date',
				position: pos,
			},
			chained_mechanisms: [],
		},
		statut: {
			type: 'text',
			id: 'statut',
			position: pos,
			title: 'Statut',
			parameters: [],
			value_mechanism: {
				kind: 'not_defined',
				id: 'statut',
				type: 'text',
				position: pos,
			},
			chained_mechanisms: [],
		},
	} as unknown as PublicodeAST

	const makeModule = (): CompiledModule => {
		const evaluate = (ctx: Record<string, TraceValue> = {}) => {
			const tjm = typeof ctx.tjm === 'number' ? ctx.tjm : 0
			const actif = ctx.actif === true
			const value = actif ? tjm * 2 : tjm
			return {
				value,
				trace: {
					net: { '': value },
					'r-tjm': { '': value },
					autre: { '': value },
					'r-tjm-2': { '': value },
					'jours.default': { '': 21 },
					'actif.default': { '': actif },
				},
				needed: ['tjm', 'jours', 'actif', 'debut', 'statut'],
				missing: ['debut', 'statut'].filter((k) => ctx[k] === undefined),
			}
		}
		return {
			default: { net: { evaluate }, autre: { evaluate } },
			outputs: { net: {}, autre: {} },
			parameters: {},
		}
	}

	it('updates onChange immediately, restores base context on exit, and recalls overrides on re-entry', () => {
		const mod = makeModule()
		const { container } = render(
			<Autodoc editableContext>
				<RulePage
					module={mod}
					ast={editableAst}
					rule="net"
					context={{ tjm: 500, debut: new Date('2024-06-01') }}
				/>
			</Autodoc>,
		)

		expect(
			container.querySelector('.publicodes-row--head .publicodes-value')
				?.textContent,
		).toBe('500 €')
		// le pli cache les paramètres par défaut/non renseignés hors édition
		expect(
			container.querySelector('.publicodes-rule-context .publicodes-fold'),
		).not.toBeNull()

		fireEvent.click(
			screen.getByRole('button', { name: 'Modifier le contexte' }),
		)
		// en mode édition : tous les champs sont dépliés et le pli disparaît
		expect(
			container.querySelector('.publicodes-rule-context .publicodes-fold'),
		).toBeNull()
		expect(
			container.querySelectorAll(
				'.publicodes-rule-context .publicodes-row--folded',
			),
		).toHaveLength(0)

		const tjmInput = screen.getByLabelText<HTMLInputElement>('TJM')
		expect(tjmInput.value).toBe('500')
		expect(
			container.querySelector('.publicodes-context-input__unit')?.textContent,
		).toBe('jour')

		const joursInput = screen.getByLabelText<HTMLInputElement>('Jours')
		expect(joursInput.value).toBe('')
		expect(joursInput.placeholder).toBe('21')

		fireEvent.change(tjmInput, { target: { value: '750' } })
		expect(
			container.querySelector('.publicodes-row--head .publicodes-value')
				?.textContent,
		).toBe('750 €')

		const actifSwitch = screen.getByRole('switch', { name: 'Actif' })
		fireEvent.click(actifSwitch)
		expect(
			container.querySelector('.publicodes-row--head .publicodes-value')
				?.textContent,
		).toBe('1\u202f500 €')

		const debutInput = screen.getByLabelText<HTMLInputElement>('Début')
		expect(debutInput.type).toBe('date')
		expect(debutInput.value).toBe('2024-06-01')
		fireEvent.change(debutInput, { target: { value: '2026-01-15' } })
		expect(debutInput.value).toBe('2026-01-15')

		const statutInput = screen.getByLabelText<HTMLInputElement>('Statut')
		fireEvent.change(statutInput, { target: { value: 'SASU' } })
		expect(statutInput.value).toBe('SASU')

		// quitter l'édition rétablit le contexte de base
		fireEvent.click(screen.getByRole('button', { name: 'Quitter l’édition' }))
		expect(
			container.querySelector('.publicodes-row--head .publicodes-value')
				?.textContent,
		).toBe('500 €')

		// revenir en mode édition restaure les valeurs précédentes
		fireEvent.click(
			screen.getByRole('button', { name: 'Modifier le contexte' }),
		)
		expect(
			container.querySelector('.publicodes-row--head .publicodes-value')
				?.textContent,
		).toBe('1\u202f500 €')
		expect(screen.getByLabelText<HTMLInputElement>('TJM').value).toBe('750')

		// vider le champ retombe sur le contexte de base au blur
		const tjmAgain = screen.getByLabelText<HTMLInputElement>('TJM')
		fireEvent.change(tjmAgain, { target: { value: '' } })
		expect(tjmAgain.value).toBe('')
		fireEvent.blur(tjmAgain)
		expect(
			container.querySelector('.publicodes-row--head .publicodes-value')
				?.textContent,
		).toBe('1\u202f000 €')
	})

	it('persists edit mode and overrides across page navigation', () => {
		const mod = makeModule()
		const App = () => {
			const [rule, setRule] = useState<'net' | 'autre'>('net')
			return (
				<Autodoc editableContext>
					<button type="button" onClick={() => setRule('autre')}>
						Aller sur Autre
					</button>
					<RulePage
						module={mod}
						ast={editableAst}
						rule={rule}
						context={{ tjm: 500, debut: new Date('2024-06-01') }}
					/>
				</Autodoc>
			)
		}
		const { container } = render(<App />)
		fireEvent.click(
			screen.getByRole('button', { name: 'Modifier le contexte' }),
		)
		fireEvent.change(screen.getByLabelText('TJM'), { target: { value: '800' } })
		fireEvent.click(screen.getByRole('button', { name: 'Aller sur Autre' }))

		expect(
			screen.getByRole('button', { name: 'Quitter l’édition' }),
		).toBeTruthy()
		expect(screen.getByLabelText<HTMLInputElement>('TJM').value).toBe('800')
		expect(
			container.querySelector('.publicodes-row--head .publicodes-value')
				?.textContent,
		).toBe('800 €')
	})

	it('keeps row order stable while editing a missing or default parameter', () => {
		const mod = makeModule()
		const { container } = render(
			<Autodoc editableContext>
				<RulePage
					module={mod}
					ast={editableAst}
					rule="net"
					context={{ tjm: 500 }}
				/>
			</Autodoc>,
		)
		const labels = () =>
			Array.from(
				container.querySelectorAll(
					'.publicodes-rule-context .publicodes-detail .publicodes-row__term',
				),
			).map((el) => el.textContent)

		fireEvent.click(
			screen.getByRole('button', { name: 'Modifier le contexte' }),
		)
		const initialOrder = labels()
		expect(initialOrder).toEqual(['Actif', 'Début', 'Jours', 'Statut', 'TJM'])

		// remplir un paramètre non renseigné et basculer un défaut ne déplace aucune ligne
		fireEvent.change(screen.getByLabelText('Statut'), {
			target: { value: 'SASU' },
		})
		fireEvent.click(screen.getByRole('switch', { name: 'Actif' }))
		expect(labels()).toEqual(initialOrder)
	})
})
