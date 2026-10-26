import { describe, expect, test } from 'bun:test'
import { p, yaml } from '../compile'

describe('Mécanisme > résoudre la dépendance circulaire', () => {
	test('simple', async () => {
		const engine = await yaml`
x:
  valeur: 4 * x - 5
  résoudre la référence circulaire: oui
`
		expect(engine['x'].evaluate().value).toBeCloseTo(1.67)
	})

	test('avec variable intermédiaire', async () => {
		const engine = await yaml`
x:
  valeur: b
  résoudre la référence circulaire: oui
b: 3 * x + 4
`
		expect(engine['x'].evaluate().value).toBeCloseTo(-2)
	})

	test('avec variable non-définie', async () => {
		const engine = await yaml`
x:
  valeur: b
  résoudre la référence circulaire: oui
b: 3 * x + c
c:
`
		expect(engine['x'].evaluate({ c: 5 }).value).toBeCloseTo(-2.5)
		expect(p.isNotDefined(engine['x'].evaluate().value)).toBe(true)
	})

	test('quand ne converge pas', async () => {
		const engine = await yaml`
x:
  valeur: x + 3
  résoudre la référence circulaire: oui
`
		expect(() => {
			engine['x'].evaluate()
		}).toThrow()
	})

	test('avec contexte', async () => {
		const engine = await yaml`
x:
  valeur: 4 * x - 2 - 5 + b
  résoudre la référence circulaire: oui
  contexte:
    b: 5
  avec:
    b:
`
		expect(engine['x'].evaluate().value).toBeCloseTo(0.67)
	})

	test('quand non-applicable', async () => {
		const engine = await yaml`
x:
  valeur: 4 * x - 5
  résoudre la référence circulaire: oui
  applicable si: non
`
		expect(p.isNotApplicable(engine['x'].evaluate().value)).toBe(true)
	})
})
