import { describe, it, expect } from 'vitest'
import { NotApplicable } from '../../trace'
import { openRow, projectRule, type ProjectionOptions } from '../index'
import {
	applicableIf,
	build,
	constant,
	expr,
	notDefined,
	ref,
	siteRef,
	sum,
} from '../../test-helpers/fixtures'

const trace = (entries: Record<string, unknown>): ProjectionOptions => ({
	evaluation: {
		trace: Object.fromEntries(
			Object.entries(entries).map(([id, value]) => [id, { '': value }]),
		) as NonNullable<ProjectionOptions['evaluation']>['trace'],
	},
	context: {},
})

describe('une référence sans remplacement', () => {
	const doc = build({
		total: { value: sum(expr(ref('base')), expr(constant(1))) },
		base: { value: sum(expr(constant(5))) },
	})

	it('ne porte aucun pli et utilise l’adresse comme clé', () => {
		const line = projectRule(doc, 'total').equation?.rows[0]
		expect(line?.fold).toBeNull()
		expect(line?.key).toBe('base')
	})

	it('ouvre la fiche de la règle qu’elle nomme', () => {
		const opened = projectRule(doc, 'total', { expanded: new Set(['base']) })
		expect(opened.equation?.rows[0].detail?.rows.length).toBe(1)
	})
})

describe('un remplacement actif', () => {
	const doc = build({
		total: {
			value: sum(
				expr(siteRef('base', { replacedBy: ['e1'] })),
				expr(constant(1)),
			),
		},
		base: { value: sum(expr(constant(5)), expr(constant(2))) },
		e1: {
			value: expr(constant(10)),
			chain: [applicableIf(expr(ref('cond')))],
		},
		cond: { value: notDefined() },
	})
	const evaluated = trace({
		total: 11,
		'total.0.expr': 10,
		'total.1.expr': 1,
		'e1.applicable_if': 10,
		'e1.applicable_if.condition.expr': true,
		cond: true,
	})

	it('garde le nom de la référence et la valeur remplacée, sans déplier d’office', () => {
		const line = projectRule(doc, 'total', evaluated).equation?.rows[0]
		expect(line?.label).toBe('Base')
		expect(line?.address).toBe('base')
		expect(line?.value.text).toBe('10 €')
		expect(line?.open).toBe(false)
		expect(line?.fold).toBeNull()
		expect(line?.key).toBe('total.0.expr')
	})

	it('affiche le remplaçant au dépliage et cache la référence derrière le pli standard', () => {
		const opened = projectRule(doc, 'total', {
			...evaluated,
			expanded: new Set(['total.0.expr']),
		})
		const line = opened.equation?.rows[0]
		expect(line?.fold).toEqual({
			id: 'total.0.expr',
			count: 1,
			label: 'Afficher 1 terme sans effet',
			expanded: false,
		})
		const rows = line?.detail?.rows ?? []
		expect(rows.map((r) => [r.gutter, r.label, r.inert, r.folded])).toEqual([
			['remplacé par', 'E1', false, false],
			['', 'Base', true, true],
		])
		expect(rows[0].value.text).toBe('10 €')
		expect(rows[1].value.state).toBe('absent')
	})

	it('révèle la référence remplacée quand le lecteur ouvre le pli, et permet de la déplier sans collision de clé', () => {
		const opened = projectRule(doc, 'total', {
			...evaluated,
			expanded: new Set(['total.0.expr', 'base']),
			folds: { 'total.0.expr': true },
		})
		const rows = opened.equation?.rows[0].detail?.rows ?? []
		expect(rows[1].folded).toBe(false)
		expect(rows[1].key).toBe('base')
		expect(rows[1].detail?.rows.length).toBe(2)
	})

	it('déplie automatiquement le remplaçant unique visible en un clic', () => {
		const expanded = openRow(doc, 'total', 'total.0.expr', evaluated)
		expect(expanded.has('total.0.expr')).toBe(true)
		expect(expanded.has('e1')).toBe(true)
	})

	it('formate la valeur du site avec le type et l’unité du remplaçant gagnant', () => {
		const mixedDoc = build({
			total: {
				value: sum(
					expr(siteRef('taux', { replacedBy: ['acre'] })),
					expr(constant(1)),
				),
			},
			taux: { value: notDefined(), unit: 'aucune' },
			acre: { value: expr(constant(15)), unit: '%' },
		})
		const line = projectRule(
			mixedDoc,
			'total',
			trace({ total: 16, 'total.0.expr': 15, 'total.1.expr': 1, acre: 15 }),
		).equation?.rows[0]
		expect(line?.value.text).toBe('15 %')
	})
})

describe('une chaîne de remplacements', () => {
	const doc = build({
		total: {
			value: sum(
				expr(
					siteRef('base', {
						replacedBy: [{ rule: 'e1', replaced_by: [{ rule: 'e2' }] }],
					}),
				),
				expr(constant(1)),
			),
		},
		base: { value: sum(expr(constant(5))) },
		e1: { value: sum(expr(constant(10))) },
		e2: { value: sum(expr(constant(15))) },
	})
	const evaluated = trace({
		total: 16,
		'total.0.expr': 15,
		'total.1.expr': 1,
		e2: 15,
	})

	it('aplatit la chaîne dans l’ordre d’évaluation et ne montre que le gagnant', () => {
		const opened = projectRule(doc, 'total', {
			...evaluated,
			expanded: new Set(['total.0.expr']),
		})
		const line = opened.equation?.rows[0]
		expect(line?.fold?.count).toBe(2)
		expect(line?.fold?.label).toBe('Afficher 2 termes sans effet')
		expect(
			line?.detail?.rows.map((r) => [r.gutter, r.label, r.inert, r.folded]),
		).toEqual([
			['remplacé par', 'E2', false, false],
			['remplacé par', 'E1', true, true],
			['', 'Base', true, true],
		])
		expect(line?.detail?.rows[0].value.text).toBe('15 €')
		expect(line?.detail?.rows[1].value.state).toBe('absent')
		expect(line?.detail?.rows[2].value.state).toBe('absent')
	})
})

describe('un remplacement exclusif', () => {
	const doc = build({
		total: {
			value: sum(
				expr(siteRef('other', { replacedBy: ['b', 'a'] })),
				expr(constant(1)),
			),
		},
		other: { value: sum(expr(constant(7))) },
		a: { value: expr(constant(100)), chain: [applicableIf(expr(ref('c')))] },
		b: { value: expr(constant(0)), chain: [applicableIf(expr(ref('c')))] },
		c: { value: notDefined() },
	})
	const evaluated = trace({
		total: 101,
		'total.0.expr': 100,
		'total.1.expr': 1,
		'b.applicable_if': NotApplicable,
		'a.applicable_if': 100,
	})

	it('retient le candidat applicable et replie l’écarté et la référence', () => {
		const opened = projectRule(doc, 'total', {
			...evaluated,
			expanded: new Set(['total.0.expr']),
		})
		const line = opened.equation?.rows[0]
		expect(line?.fold?.count).toBe(2)
		expect(
			line?.detail?.rows.map((r) => [
				r.gutter,
				r.label,
				r.value.text,
				r.inert,
				r.folded,
			]),
		).toEqual([
			['remplacé par', 'B', 'non applicable', true, true],
			['remplacé par', 'A', '100 €', false, false],
			['', 'Other', null, true, true],
		])
	})
})

describe('une référence rendue non applicable', () => {
	const doc = build({
		total: {
			value: sum(
				expr(
					siteRef('base', {
						madeNotApplicableBy: ['v'],
						replacedBy: ['e1'],
					}),
				),
				expr(constant(1)),
			),
		},
		base: { value: sum(expr(constant(5))) },
		e1: { value: sum(expr(constant(10))) },
		v: { value: notDefined() },
	})
	const evaluated = trace({
		total: 1,
		'total.0.expr': NotApplicable,
		'total.1.expr': 1,
		v: true,
	})

	it('place la condition en tête et replie remplacement et référence', () => {
		const opened = projectRule(doc, 'total', {
			...evaluated,
			expanded: new Set(['total.0.expr']),
		})
		const baseRow = opened.equation?.rows.find((r) => r.address === 'base')
		expect(baseRow?.value.state).toBe('not_applicable')
		expect(baseRow?.fold?.count).toBe(2)
		expect(
			baseRow?.detail?.rows.map((r) => [r.gutter, r.label, r.inert, r.folded]),
		).toEqual([
			['rendu non applicable par', 'V', false, false],
			['remplacé par', 'E1', true, true],
			['', 'Base', true, true],
		])
	})
})

describe('aucun remplacement actif', () => {
	const doc = build({
		total: {
			value: sum(
				expr(siteRef('base', { replacedBy: ['e1'] })),
				expr(constant(1)),
			),
		},
		base: { value: sum(expr(constant(3)), expr(constant(2))) },
		e1: { value: expr(constant(10)), chain: [applicableIf(expr(ref('c')))] },
		c: { value: notDefined() },
	})
	const evaluated = trace({
		total: 6,
		'total.0.expr': 5,
		'total.1.expr': 1,
		base: 5,
		'base.0.expr': 3,
		'base.1.expr': 2,
		'e1.applicable_if': NotApplicable,
	})

	it('ouvre directement la fiche de la référence et range le remplacement écarté dans son pli', () => {
		const opened = projectRule(doc, 'total', {
			...evaluated,
			expanded: new Set(['total.0.expr']),
		})
		const line = opened.equation?.rows[0]
		expect(line?.fold).toEqual({
			id: 'total.0.expr',
			count: 1,
			label: 'Afficher 1 terme sans effet',
			expanded: false,
		})
		const rows = line?.detail?.rows ?? []
		expect(rows.map((r) => [r.gutter, r.label, r.inert, r.folded])).toEqual([
			['=', null, false, false],
			['+', null, false, false],
			['remplacé par', 'E1', true, true],
		])
		expect(rows[2].value.text).toBe('non applicable')
		expect(rows[2].modifier).toBe(true)
	})

	it('laisse ouvrable une référence constante dont le remplacement a été écarté', () => {
		const literalDoc = build({
			total: {
				value: sum(
					expr(siteRef('base', { replacedBy: ['e1'] })),
					expr(constant(1)),
				),
			},
			base: { value: expr(constant(5)) },
			e1: { value: expr(constant(10)), chain: [applicableIf(expr(ref('c')))] },
			c: { value: notDefined() },
		})
		const literalEval = trace({
			total: 6,
			'total.0.expr': 5,
			'total.1.expr': 1,
			'base.expr': 5,
			'e1.applicable_if': NotApplicable,
		})
		const closed = projectRule(literalDoc, 'total', literalEval).equation
			?.rows[0]
		expect(closed?.key).toBe('total.0.expr')
		const opened = projectRule(literalDoc, 'total', {
			...literalEval,
			expanded: new Set(['total.0.expr']),
		}).equation?.rows[0]
		expect(
			opened?.detail?.rows.map((r) => [r.gutter, r.label, r.folded]),
		).toEqual([['remplacé par', 'E1', false]])
	})
})

describe('le site sans évaluation (mode fiche)', () => {
	const doc = build({
		total: {
			value: sum(
				expr(
					siteRef('base', {
						madeNotApplicableBy: ['v'],
						replacedBy: [{ rule: 'e1', replaced_by: [{ rule: 'e2' }] }],
					}),
				),
				expr(constant(1)),
			),
		},
		base: { value: sum(expr(constant(5))) },
		e1: { value: sum(expr(constant(10))) },
		e2: { value: sum(expr(constant(15))) },
		v: { value: notDefined() },
	})

	it('liste toutes les clauses dans l’ordre d’évaluation puis la référence, sans pli', () => {
		const opened = projectRule(doc, 'total', {
			expanded: new Set(['total.0.expr']),
		})
		const line = opened.equation?.rows[0]
		expect(line?.fold).toBeNull()
		expect(
			line?.detail?.rows.map((r) => [
				r.gutter,
				r.label,
				r.value.state,
				r.folded,
			]),
		).toEqual([
			['rendu non applicable par', 'V', 'absent', false],
			['remplacé par', 'E2', 'absent', false],
			['remplacé par', 'E1', 'absent', false],
			['', 'Base', 'absent', false],
		])
	})
})
