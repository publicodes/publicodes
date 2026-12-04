import { describe, expect, it, test } from 'bun:test'
import { yaml } from '../compile'

describe('Mécanisme > contexte', () => {
	test('simple', async () => {
		const engine = await yaml`
salaire brut:
  par défaut: 2000€
salaire net: 50% * salaire brut
SMIC brut: 1000€

SMIC net:
  valeur: salaire net
  contexte:
    salaire brut: SMIC brut
`

		expect(engine['SMIC net'].evaluate()).toMatchObject({
			value: 500,
			missing: [],
		})
	})

	// @FIXME
	test.skip('avec règle imbriqué (cycle)', async () => {
		const engine = await yaml`
cotisation:
  valeur: 10% * salaire brut
  plafond: plafond
  avec:
    plafond:
      valeur: cotisation
      contexte:
        salaire brut: 1000 €
        plafond: non
salaire brut: 10000 €
`

		expect(engine['cotisation'].evaluate()).toMatchObject({
			value: 100,
			missing: [],
		})
	})

	test('les variables remplacé dans un contexte sont évaluées en dehors de ce dernier', async () => {
		const engine = await yaml`
test:
  valeur: a
  avec:
    a: b
    b:
      par défaut: 5
  contexte:
    b: b + 10
`

		expect(engine['test'].evaluate()).toMatchObject({
			value: 15,
			missing: ['test . b'],
			needed: ['test . b'],
		})
	})

	test('les variables remplacé dans un contexte sont évaluées en dehors de ce dernier (composé)', async () => {
		const engine = await yaml`
test:
  valeur: a + b
  avec:
    a:
      par défaut: 5
    b:
      par défaut: 10
  contexte:
    a: a + b
    b: 0
`
		expect(engine['test'].evaluate()).toMatchObject({
			value: 15,
			missing: ['test . a', 'test . b'],
			needed: ['test . a', 'test . b'],
		})
	})

	test('contexte imbriqué', async () => {
		// Lors de plusieurs contextes imbriqués, le contexte le plus profond a la priorité.
		const engine = await yaml`
x:
  # valeur attendue: 4
  valeur: y + a
  contexte:
    a: 1
    b: 1

y:
  # valeur attendue: 2
  valeur: z
  contexte:
    a: 2

z: a + b
a:
  par défaut: 0
b:
  par défaut: 0
`
		expect(engine['x'].evaluate()).toMatchObject({
			value: 4,
		})

		expect(engine['y'].evaluate()).toMatchObject({
			value: 2,
			missing: ['b'],
			needed: ['b'],
		})
	})

	test('deux contextes différents sur la même variable', async () => {
		// Lors de plusieurs contextes imbriqués, le contexte le plus profond a la priorité.
		const engine = await yaml`
x:
  valeur: a
  contexte:
    a: 1

y:
  valeur: a
  contexte:
    a: 2

z: a

a:
  par défaut: 3
test: x + y + z
`
		expect(engine['x'].evaluate()).toMatchObject({
			value: 1,
			missing: [],
		})

		expect(engine['y'].evaluate()).toMatchObject({
			value: 2,
			missing: [],
		})

		expect(engine['test'].evaluate()).toMatchObject({
			value: 6,
			missing: ['a'],
		})

		expect(
			engine['test'].evaluate({
				a: 4,
			}),
		).toMatchObject({
			value: 7,
			missing: [],
		})
	})

	// @TODO
	it.skip('contexte et inversion fonctionnent ensemble', async () => {
		const engine = await yaml`
test:
  valeur: b
  avec:
    a: 4 * b
    b:
      inversion numérique:
        - a
      contexte:
        a: 8
`
		expect(engine['test'].evaluate()).toMatchObject({
			value: 2,
			missing: [],
		})
	})
})
