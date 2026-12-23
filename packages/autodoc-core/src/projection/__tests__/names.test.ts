import { describe, expect, it } from 'vitest'
import { nameOf } from '../../declared-api'
import { NotApplicable, type Trace } from '../../trace'
import {
	binary,
	build,
	constant,
	expr,
	notDefined,
	ref,
	siteRef,
} from '../../test-helpers/fixtures'
import { displayName } from '../names'
import { projectRule } from '../index'

describe('displayName — désambiguation', () => {
	it('laisse intacts les noms uniques', () => {
		const ast = build({
			'groupe . brut': { title: 'Brut', value: notDefined() },
			'groupe . net': { value: notDefined() },
		})
		expect(displayName(ast, 'groupe . brut')).toBe('Brut')
		expect(displayName(ast, 'groupe . net')).toBe('Net')
	})

	it('ajoute le plus proche parent qui diffère suivi de ›', () => {
		const ast = build({
			'TFC . métiers': { title: 'Métiers', value: notDefined() },
			'TFC . métiers . taux service': { value: expr(constant(0.48)) },
			'TFC . métiers . taux Alsace . taux service': {
				value: expr(constant(0.83)),
			},
			'TFC . métiers . taux Moselle . taux service': {
				value: expr(constant(0.65)),
			},
		})
		expect(displayName(ast, 'TFC . métiers . taux service')).toBe(
			'Métiers › Taux service',
		)
		expect(displayName(ast, 'TFC . métiers . taux Alsace . taux service')).toBe(
			'Taux Alsace › Taux service',
		)
		expect(
			displayName(ast, 'TFC . métiers . taux Moselle . taux service'),
		).toBe('Taux Moselle › Taux service')
	})

	it('utilise le titre du parent quand il en porte un', () => {
		const ast = build({
			cotisations: { title: 'Cotisations sociales', value: notDefined() },
			'cotisations . répartition': { value: notDefined() },
			'cotisations . service BIC . répartition': { value: notDefined() },
		})
		expect(displayName(ast, 'cotisations . répartition')).toBe(
			'Cotisations sociales › Répartition',
		)
		expect(displayName(ast, 'cotisations . service BIC . répartition')).toBe(
			'Service BIC › Répartition',
		)
	})

	it('saute les parents intermédiaires identiques', () => {
		const ast = build({
			'cotisations . service BIC . répartition . maladie-maternité': {
				value: notDefined(),
			},
			'cotisations . service BNC . répartition . maladie-maternité': {
				value: notDefined(),
			},
		})
		expect(
			displayName(
				ast,
				'cotisations . service BIC . répartition . maladie-maternité',
			),
		).toBe('Service BIC › Maladie-maternité')
		expect(
			displayName(
				ast,
				'cotisations . service BNC . répartition . maladie-maternité',
			),
		).toBe('Service BNC › Maladie-maternité')
	})

	it('omet un parent intermédiaire redondant quand un groupe a des profondeurs mixtes', () => {
		const ast = build({
			cotisations: { title: 'Cotisations sociales', value: notDefined() },
			'Cipav . retraite complémentaire': { value: notDefined() },
			'cotisations . répartition . retraite complémentaire': {
				value: notDefined(),
			},
			'cotisations . service BIC . répartition . retraite complémentaire': {
				value: notDefined(),
			},
			'cotisations . service BNC . répartition . retraite complémentaire': {
				value: notDefined(),
			},
		})
		expect(displayName(ast, 'Cipav . retraite complémentaire')).toBe(
			'Cipav › Retraite complémentaire',
		)
		expect(
			displayName(ast, 'cotisations . répartition . retraite complémentaire'),
		).toBe('Cotisations sociales › Retraite complémentaire')
		expect(
			displayName(
				ast,
				'cotisations . service BIC . répartition . retraite complémentaire',
			),
		).toBe('Service BIC › Retraite complémentaire')
		expect(
			displayName(
				ast,
				'cotisations . service BNC . répartition . retraite complémentaire',
			),
		).toBe('Service BNC › Retraite complémentaire')
	})

	it('conserve plusieurs parents quand deux axes diffèrent', () => {
		const ast = build({
			'service BIC . répartition . maladie . taux': { value: notDefined() },
			'service BIC . répartition . retraite . taux': { value: notDefined() },
			'service BNC . répartition . maladie . taux': { value: notDefined() },
			'service BNC . répartition . retraite . taux': { value: notDefined() },
		})
		expect(displayName(ast, 'service BIC . répartition . maladie . taux')).toBe(
			'Service BIC › Maladie › Taux',
		)
		expect(
			displayName(ast, 'service BIC . répartition . retraite . taux'),
		).toBe('Service BIC › Retraite › Taux')
		expect(displayName(ast, 'service BNC . répartition . maladie . taux')).toBe(
			'Service BNC › Maladie › Taux',
		)
		expect(
			displayName(ast, 'service BNC . répartition . retraite . taux'),
		).toBe('Service BNC › Retraite › Taux')
	})

	it('laisse sans préfixe une règle racine en collision avec des règles imbriquées', () => {
		const ast = build({
			impôt: { value: notDefined() },
			'rémunération . impôt': { value: notDefined() },
			'dirigeant . auto-entrepreneur . impôt': { value: notDefined() },
		})
		expect(displayName(ast, 'impôt')).toBe('Impôt')
		expect(displayName(ast, 'rémunération . impôt')).toBe(
			'Rémunération › Impôt',
		)
		expect(displayName(ast, 'dirigeant . auto-entrepreneur . impôt')).toBe(
			'Auto-entrepreneur › Impôt',
		)
	})

	it('ne crée jamais de collision en retirant un parent intermédiaire', () => {
		const ast = build({
			'c . z . foo': { value: notDefined() },
			'c . b . foo': { value: notDefined() },
			'd . b . foo': { value: notDefined() },
			'c . b . x . foo': { value: notDefined() },
			'e . b . x . foo': { value: notDefined() },
		})
		const names = Object.keys(ast).map((address) => displayName(ast, address))
		expect(new Set(names).size).toBe(names.length)
	})

	it('désambiguïse les sites de remplacement de façon stable au dépliage', () => {
		const ast = build({
			'métiers . taux service': { value: expr(constant(0.48)), unit: '%' },
			'métiers . taux Alsace . taux service': {
				value: expr(constant(0.83)),
				unit: '%',
			},
			'métiers . taux Moselle . taux service': {
				value: expr(constant(0.65)),
				unit: '%',
			},
			sortie: {
				value: expr(
					siteRef('métiers . taux service', {
						replacedBy: [
							'métiers . taux Alsace . taux service',
							'métiers . taux Moselle . taux service',
						],
					}),
				),
				unit: '%',
			},
		})
		const trace: Trace = {
			sortie: { '': 0.83 },
			'sortie.expr': { '': 0.83 },
			'métiers . taux service': { '': 0.48 },
			'métiers . taux Alsace . taux service': { '': 0.83 },
			'métiers . taux Moselle . taux service': { '': NotApplicable },
		}
		const closed = projectRule(ast, 'sortie', { evaluation: { trace } })
		const siteRow = closed.equation?.rows[0]
		expect(siteRow?.label).toBe('Métiers › Taux service')

		const opened = projectRule(ast, 'sortie', {
			evaluation: { trace },
			expanded: new Set(siteRow?.key ? [siteRow.key] : []),
		})
		expect(opened.equation?.rows[0]?.label).toBe('Métiers › Taux service')
		expect(
			opened.equation?.rows[0]?.detail?.rows.map((row) => row.label),
		).toEqual([
			'Taux Alsace › Taux service',
			'Taux Moselle › Taux service',
			'Métiers › Taux service',
		])
	})

	it('omet le préfixe quand la règle parente est déjà dépliée dans la pile courante', () => {
		const ast = build({
			base: { value: expr(constant(5000)), unit: '€/an' },
			métiers: {
				value: expr(
					binary(
						'mul',
						ref('base'),
						siteRef('métiers . taux service', {
							replacedBy: [
								'métiers . taux Alsace . taux service',
								'métiers . taux Moselle . taux service',
							],
						}),
					),
				),
				unit: '€/an',
			},
			'métiers . taux service': { value: expr(constant(0.48)), unit: '%' },
			'métiers . taux Alsace . taux service': {
				value: expr(constant(0.83)),
				unit: '%',
			},
			'métiers . taux Moselle . taux service': {
				value: expr(constant(0.65)),
				unit: '%',
			},
		})
		const trace: Trace = {
			métiers: { '': 42 },
			'métiers.expr': { '': 42 },
			base: { '': 5000 },
			'métiers . taux service': { '': 0.48 },
			'métiers . taux Alsace . taux service': { '': 0.83 },
			'métiers . taux Moselle . taux service': { '': NotApplicable },
		}

		// Hors de `métiers`, le titre de page garde son préfixe
		expect(projectRule(ast, 'métiers . taux service').name).toBe(
			'Métiers › Taux service',
		)

		// Dans `métiers`, `Métiers ›` est omis sur le résumé, la ligne et le site de remplacement
		const view = projectRule(ast, 'métiers', { evaluation: { trace } })
		expect(view.equation?.inlineTerm).toBe('Base × Taux service')
		const tauxRow = view.equation?.rows[1]
		expect(tauxRow?.label).toBe('Taux service')

		const opened = projectRule(ast, 'métiers', {
			evaluation: { trace },
			expanded: new Set(tauxRow?.key ? [tauxRow.key] : []),
		})
		expect(opened.equation?.rows[1]?.label).toBe('Taux service')
		expect(
			opened.equation?.rows[1]?.detail?.rows.map((row) => row.label),
		).toEqual([
			'Taux Alsace › Taux service',
			'Taux Moselle › Taux service',
			'Taux service',
		])
	})

	it('désambiguïse aussi nameOf sur une API déclarée', () => {
		const source = {
			'Acre . taux service BIC': {},
			'DROM . taux service BIC': {},
			'cotisations . total': { title: 'Total' },
		}
		expect(nameOf('Acre . taux service BIC', source)).toBe(
			'Acre › Taux service BIC',
		)
		expect(nameOf('DROM . taux service BIC', source)).toBe(
			'DROM › Taux service BIC',
		)
		expect(nameOf('cotisations . total', source)).toBe('Total')
	})
})
