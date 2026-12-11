import { describe, expect, it } from 'vitest'
import { NotDefined, type Trace } from '../../trace'
import { openedWithPage, projectRule } from '../index'
import {
	build,
	constant,
	defaultTo,
	expr,
	ref,
	rootFinding,
	sum,
} from '../../test-helpers/fixtures'

describe('inversion numérique', () => {
	const doc = build({
		'revenu net': {
			title: 'Revenu net avant impôt',
			unit: '€/an',
			value: expr(ref('total')),
		},
		'revenu après impôt': {
			title: 'Revenu net après impôt',
			unit: '€/an',
			value: expr(ref('total')),
		},
		total: {
			title: 'Total',
			unit: '€/an',
			value: rootFinding(['revenu net', 'revenu après impôt']),
		},
	})

	it('montre la structure complète sans évaluation, avec lien vers la page de chaque cible', () => {
		const view = projectRule(doc, 'total', {
			pages: new Set(['revenu net', 'revenu après impôt']),
		})
		const rows = view.equation?.rows ?? []
		expect(rows.map((row) => [row.gutter, row.label, row.folded])).toEqual([
			['paramètre d’entrée', null, false],
			['inversion numérique', 'Revenu net avant impôt', false],
			['inversion numérique', 'Revenu net après impôt', false],
		])
		expect(rows[1].key).toBeNull()
		expect(rows[1].page?.address).toBe('revenu net')
		expect(rows[2].page?.address).toBe('revenu après impôt')
	})

	it('affiche la cible qui a résolu l’inversion et replie l’entrée directe et les autres cibles', () => {
		const trace: Trace = { total: { '': 17304 } }
		const view = projectRule(doc, 'total', {
			context: { 'revenu net': 15000 },
			evaluation: { trace },
		})
		expect(view.answer?.value.text).toBe('17\u202f304 €/an')
		expect(
			view.equation?.rows.map((row) => [
				row.gutter,
				row.label,
				row.value.text,
				row.folded,
			]),
		).toEqual([
			['paramètre d’entrée', null, 'non renseignée', true],
			[
				'inversion numérique',
				'Revenu net avant impôt',
				'15\u202f000 €/an',
				false,
			],
			['inversion numérique', 'Revenu net après impôt', 'non défini', true],
		])
		expect(view.equation?.fold?.count).toBe(2)
		expect(view.equation?.fold?.expanded).toBe(false)
	})

	it('retient la seconde cible quand seule celle-ci est fournie', () => {
		const trace: Trace = { total: { '': 19000 } }
		const view = projectRule(doc, 'total', {
			context: { 'revenu après impôt': 12000 },
			evaluation: { trace },
		})
		expect(
			view.equation?.rows.map((row) => [row.label, row.value.text, row.folded]),
		).toEqual([
			[null, 'non renseignée', true],
			['Revenu net avant impôt', 'non défini', true],
			['Revenu net après impôt', '12\u202f000 €/an', false],
		])
		expect(view.equation?.fold?.count).toBe(2)
		expect(view.equation?.fold?.expanded).toBe(false)
	})

	it('privilégie la première cible dans l’ordre déclaré quand plusieurs sont fournies', () => {
		const trace: Trace = { total: { '': 17304 } }
		const view = projectRule(doc, 'total', {
			context: { 'revenu net': 15000, 'revenu après impôt': 12000 },
			evaluation: { trace },
		})
		expect(view.equation?.rows.map((row) => [row.label, row.folded])).toEqual([
			[null, true],
			['Revenu net avant impôt', false],
			['Revenu net après impôt', true],
		])
	})

	it('montre l’entrée directe et replie l’inversion quand la règle est fournie dans le contexte', () => {
		const trace: Trace = { total: { '': 20000 } }
		const view = projectRule(doc, 'total', {
			context: { total: 20000 },
			evaluation: { trace },
		})
		expect(
			view.equation?.rows.map((row) => [
				row.gutter,
				row.value.text,
				row.folded,
			]),
		).toEqual([
			['paramètre d’entrée', '20\u202f000 €/an', false],
			['inversion numérique', 'non défini', true],
			['inversion numérique', 'non défini', true],
		])
		expect(view.equation?.fold?.count).toBe(2)
		expect(view.equation?.fold?.expanded).toBe(false)
	})

	it('laisse toutes les voies visibles quand ni la règle ni aucune cible n’est fournie', () => {
		const trace: Trace = { total: { '': NotDefined } }
		const view = projectRule(doc, 'total', {
			context: {},
			evaluation: { trace },
		})
		expect(view.equation?.rows.map((row) => row.folded)).toEqual([
			false,
			false,
			false,
		])
		expect(view.equation?.fold?.expanded).toBe(true)
	})

	it('déplie automatiquement la règle inversée sans boucler sur la cible', () => {
		const model = build({
			'revenu net': {
				title: 'Revenu net avant impôt',
				unit: '€/an',
				value: expr(ref('ca')),
			},
			total: {
				title: 'Total',
				unit: '€/an',
				value: rootFinding(['revenu net']),
			},
			ca: {
				title: 'Chiffre d’affaires',
				unit: '€/an',
				value: expr(ref('total')),
				chain: [defaultTo(sum(expr(constant(10000)), expr(constant(5000))))],
			},
		})
		const options = {
			context: { 'revenu net': 15000 },
			evaluation: {
				trace: {
					ca: { '': 17304 },
					'ca.expr': { '': 17304 },
					'ca.default': { '': 17304 },
					total: { '': 17304 },
				} as Trace,
			},
		}
		const expanded = openedWithPage(model, 'ca', options)
		expect([...expanded]).toEqual(['total'])

		const page = projectRule(model, 'ca', { ...options, expanded })
		const totalRow = page.equation?.rows[0]
		expect(totalRow?.open).toBe(true)
		expect(
			totalRow?.detail?.rows
				.filter((row) => !row.folded)
				.map((row) => [row.gutter, row.label, row.value.text]),
		).toEqual([
			['inversion numérique', 'Revenu net avant impôt', '15\u202f000 €/an'],
		])
	})
})
