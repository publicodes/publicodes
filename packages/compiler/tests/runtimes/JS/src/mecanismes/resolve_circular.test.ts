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
