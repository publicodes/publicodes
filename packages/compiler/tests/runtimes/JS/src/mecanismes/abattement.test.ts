import { describe, test, expect, beforeAll } from 'bun:test'
import { TestPublicodes, yaml, p } from '../compile'

describe('Mécanisme > abattement', () => {
	describe('simples', () => {
		let engine: TestPublicodes
		beforeAll(async () => {
			engine = await yaml`
abattement flat:
  valeur: 10000€
  abattement: 2000€

abattement flat 2:
  valeur: 5000
  abattement: 1000€

abattement flat 3:
  valeur: 1000
  abattement: 2000€

abattement pourcentage:
  valeur: 10000€
  abattement: 10%

abattement pourcentage 2:
  valeur: 5000€
  abattement: 20%

abattement pourcentage 3:
  valeur: 2000€
  abattement: 10%

abattement pourcentage 4:
  valeur: 20%
  abattement: 10%
`
		})

		test.each([
			['abattement flat', 8000],
			['abattement flat 2', 4000],
			['abattement flat 3', 0],
			['abattement pourcentage', 9000],
			['abattement pourcentage 2', 4000],
			['abattement pourcentage 3', 1800],
		])('%s', (name, expected) => {
			expect(engine[name].evaluate().value).toBe(expected)
		})

		test('abattement pourcentage 4', () => {
			// 20% = 0.2 et 10% = 0.1, donc 0.2 - (0.2 * 0.1) = 0.18
			expect(engine['abattement pourcentage 4'].evaluate().value).toBeCloseTo(
				0.18,
				10,
			)
		})
	})

	test('quand non-définie', async () => {
		const engine = await yaml`
abattement:
  valeur: 10000€
  abattement: montant
montant:
`

		expect(p.isNotDefined(engine['abattement'].evaluate().value)).toBeTrue()
	})

	test('quand non-applicable', async () => {
		const engine = await yaml`
abattement:
  valeur: 10000€
  abattement: montant
montant:
  valeur: 2000
  applicable si: est applicable
  avec:
    est applicable:
      par défaut: oui
`

		expect(
			engine['abattement'].evaluate({ 'montant . est applicable': true }).value,
		).toBe(8000)
		expect(
			engine['abattement'].evaluate({ 'montant . est applicable': false })
				.value,
		).toBe(10000)
	})
})
