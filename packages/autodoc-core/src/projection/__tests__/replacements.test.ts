import { describe, expect, it } from 'vitest'
import { NotApplicable, NotDefined } from '../../trace'
import { projectRuleReplacements } from '../replacements'
import {
	build,
	constant,
	expr,
	notDefined,
	replaceClause,
} from '../../test-helpers/fixtures'

describe('projectRuleReplacements', () => {
	it('retourne null quand la règle ne déclare ni remplacement ni effet d’applicabilité', () => {
		const doc = build({
			taux: { value: expr(constant(20)), unit: '%' },
		})
		expect(projectRuleReplacements(doc, 'taux')).toBeNull()
		expect(projectRuleReplacements(doc, 'inconnue')).toBeNull()
	})

	it('projette une clause `remplace` simple et un lien vers sa page si la cible en a une', () => {
		const doc = build({
			taux: { value: expr(constant(40)), unit: '%', public: true },
			charges: { value: expr(constant(100)) },
			exonération: {
				value: expr(constant(0)),
				unit: '%',
				replaces: [replaceClause('taux')],
				makesNotApplicable: [replaceClause('charges')],
			},
		})
		const view = projectRuleReplacements(doc, 'exonération')
		expect(view?.rows.map((row) => [row.gutter, row.label, row.open])).toEqual([
			['remplace', 'Taux', false],
			['rend non applicable', 'Charges', false],
		])
		expect(view?.rows[0].gutterIsMechanism).toBe(true)
		expect(view?.rows[0].page).toEqual({ address: 'taux', name: 'Taux' })
		expect(view?.rows[0].detail).toBeNull()
		expect(view?.rows[1].page).toBeNull()
	})

	it('projette `dans`, `sauf dans` et `exclusif` dans une fiche statique sous la clause', () => {
		const doc = build({
			taux: { value: expr(constant(40)), unit: '%', public: true },
			cotisations: { value: expr(constant(100)), public: true },
			'cotisations . annexe': { value: expr(constant(10)) },
			'cotisations . exception': { value: expr(constant(0)) },
			exonération: {
				value: expr(constant(0)),
				unit: '%',
				replaces: [
					replaceClause('taux', {
						onlyIn: ['cotisations', 'cotisations . annexe'],
						exceptIn: ['cotisations . exception'],
						exclusive: true,
					}),
				],
			},
		})
		const view = projectRuleReplacements(doc, 'exonération')
		const [row] = view?.rows ?? []
		expect(row.open).toBe(true)
		expect(row.key).toBeNull()
		expect(row.detail?.header).toBeNull()
		expect(
			row.detail?.rows.map((sub) => [
				sub.gutter,
				sub.gutterIsMechanism,
				sub.label,
				sub.value.text,
				sub.depth,
			]),
		).toEqual([
			['dans', true, 'Cotisations', null, 1],
			['', false, 'Annexe', null, 1],
			['sauf dans', true, 'Exception', null, 1],
			['exclusif', true, null, 'oui', 1],
		])
		expect(row.detail?.rows[0].page).toEqual({
			address: 'cotisations',
			name: 'Cotisations',
		})
		expect(row.detail?.rows[1].page).toBeNull()
	})

	it('n’éteint rien sans évaluation, et suit la sémantique du moteur avec évaluation', () => {
		const doc = build({
			a: { value: notDefined() },
			b: { value: notDefined() },
			regle: {
				value: expr(constant(0)),
				replaces: [replaceClause('a', { exclusive: true })],
				makesNotApplicable: [replaceClause('b')],
			},
		})

		const unevaluated = projectRuleReplacements(doc, 'regle')
		expect(unevaluated?.rows.map((r) => r.inert)).toEqual([false, false])

		const notApplicable = projectRuleReplacements(doc, 'regle', {
			result: {
				state: 'not_applicable',
				value: NotApplicable,
				text: 'non applicable',
			},
		})
		expect(notApplicable?.rows.map((r) => r.inert)).toEqual([true, true])
		expect(notApplicable?.rows[0].detail?.rows[0].inert).toBe(true)

		const falsy = projectRuleReplacements(doc, 'regle', {
			result: { state: 'value', value: false, text: 'non' },
		})
		expect(falsy?.rows.map((r) => r.inert)).toEqual([false, true])

		const notDef = projectRuleReplacements(doc, 'regle', {
			result: { state: 'not_defined', value: NotDefined, text: 'non défini' },
		})
		expect(notDef?.rows.map((r) => r.inert)).toEqual([false, true])

		const truthy = projectRuleReplacements(doc, 'regle', {
			result: { state: 'value', value: true, text: 'oui' },
		})
		expect(truthy?.rows.map((r) => r.inert)).toEqual([false, false])
	})
})
