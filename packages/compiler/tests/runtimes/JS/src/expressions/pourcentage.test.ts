import { describe, it, expect, spyOn } from 'bun:test'
import { yaml } from '../compile'

describe('Expressions > pourcentage', () => {
	it('constante', async () => {
		const { constante } = await yaml`

constante:
  valeur: 38.1%
    `
		expect(constante.evaluate().value).toEqual(0.381)
		expect(constante.unit).toBe('%')
	})

	it('soustraction', async () => {
		const { soustraction } = await yaml`
taux: 75%

soustraction:
  valeur: 100% - taux
    `
		expect(soustraction.evaluate().value).toEqual(0.25)
		expect(soustraction.unit).toBe('%')
	})

	it("unité: '%' est dépréciée", async () => {
		// Déprécié : un avertissement E045 est émis à la compilation. Contrairement
		// au littéral `89%` (qui vaut 0.89), `unité: '%'` ne convertit pas la
		// valeur : elle reste brute, seul le marqueur d'unité '%' est conservé.
		const warn = spyOn(console, 'warn').mockImplementation(() => {})
		try {
			const { taux, literal } = await yaml`
taux:
  unité: '%'
  valeur: 89

literal: 89%
`
			expect(warn).toHaveBeenCalled()
			const warning = String(warn.mock.calls[0]?.[0] ?? '')
			expect(warning).toContain('E045')
			expect(warning).toContain('dépréciée')
			expect(taux.evaluate().value).toEqual(89)
			expect(taux.unit).toBe('%')
			expect(literal.evaluate().value).toEqual(0.89)
			expect(literal.unit).toBe('%')
		} finally {
			warn.mockRestore()
		}
	})

	it('addition et soustraction de pourcentages', async () => {
		const { a, c } = await yaml`
    a: 100% - 40%
    c: 40% + 5%
    `
		expect(a.evaluate().value).toEqual(0.6)
		expect(a.unit).toBe('%')
		expect(c.evaluate().value).toEqual(0.45)
		expect(c.unit).toBe('%')
	})

	it('pourcentage et valeur sans unité sont compatibles', async () => {
		const { a, b, c } = await yaml`
a: 100% - 1
b: 1 - 40%
c: 50% + 1
`
		expect(a.evaluate().value).toEqual(0)
		expect(b.evaluate().value).toEqual(0.6)
		expect(c.evaluate().value).toEqual(1.5)
	})

	it('multiplication et division', async () => {
		const { a, b, c, d, e } = await yaml`
a: 10% * 50€
b: 2000€ * 10%
c: 4€ / 85%
d: 50% * 20%
e: 100% / 4%
`
		expect(a.evaluate().value).toEqual(5)
		expect(a.unit).toBe('€')
		expect(b.evaluate().value).toEqual(200)
		expect(b.unit).toBe('€')
		expect(c.evaluate().value).toBeCloseTo(4.70588235294118, 10)
		expect(c.unit).toBe('€')
		expect(d.evaluate().value).toEqual(0.1)
		expect(d.unit).toBe('ratio')
		expect(e.evaluate().value).toEqual(25)
		expect(e.unit).toBe('ratio')
	})

	it('pourcentage et autre unité sont incompatibles', async () => {
		await Promise.all([
			expect(yaml`
a: 3€ + 3%
`).rejects.toThrowError('unités non compatibles'),
			expect(yaml`
a: 3€ + 3%/an
`).rejects.toThrowError('unités non compatibles'),
			// Un ratio ne peut pas être mélangé à un pourcentage (issue #931)
			expect(yaml`
a: 3€/10€ + 10%
`).rejects.toThrowError('unités non compatibles'),
		])
	})

	it('addition de nombres sans unité reste valide', async () => {
		const { b } = await yaml`
a: 4
b: 3 + a
`
		expect(b.evaluate().value).toEqual(7)
	})

	it('pourcentages dans une liste', async () => {
		const { somme, moyenne, minimum, maximum } = await yaml`
    somme:
      somme:
        - 40%
        - 5%

    moyenne:
      moyenne:
        - 40%
        - 5%

    minimum:
      le minimum de:
        - 40%
        - 5%

    maximum:
      le maximum de:
        - 40%
        - 5%
    `
		expect(somme.evaluate().value).toEqual(0.45)
		expect(somme.unit).toBe('%')
		expect(moyenne.evaluate().value).toEqual(0.225)
		expect(moyenne.unit).toBe('%')
		expect(minimum.evaluate().value).toEqual(0.05)
		expect(minimum.unit).toBe('%')
		expect(maximum.evaluate().value).toEqual(0.4)
		expect(maximum.unit).toBe('%')
	})

	it('mélange de pourcentages et de nombres dans une liste', async () => {
		const { a, b, c, d } = await yaml`
a:
  somme:
    - 100%
    - 1
b:
  moyenne:
    - 40%
    - 1
c:
  le minimum de:
    - 40%
    - 1
d:
  le maximum de:
    - 40%
    - 1
`
		expect(a.evaluate().value).toEqual(2)
		expect(b.evaluate().value).toBeCloseTo(0.7, 10)
		expect(c.evaluate().value).toEqual(0.4)
		expect(d.evaluate().value).toEqual(1)
	})

	it('simplification dans les multiplications', async () => {
		const { multiplication } = await yaml`

salaire:
  unité: €
multiplication:  38.1% * salaire
    `
		expect(
			multiplication.evaluate({
				salaire: 1000,
			}).value,
		).toEqual(381)
		expect(multiplication.unit).toBe('€')
	})
	it('inférence  dans les multiplications', async () => {
		const { salaire } = await yaml`

salaire:
multiplication:
  unité: €
  valeur: 38.1% * salaire
`
		expect(salaire.unit).toBe('€')
	})

	it('simplification dans les multiplications - 2', async () => {
		const { a, b, c, d } = await yaml`
    a: 50W / 200% #25W
    b: 10 %/étoiles * 5 étoiles #0.5 = 50%
    c: 40 kg * 50% #20kg
    d: 20 * 5% #1
    `
		expect(a.evaluate().value).toEqual(25)
		expect(a.unit).toBe('W')
		expect(b.evaluate().value).toEqual(0.5)
		expect(b.unit).toBe('%')
		expect(c.evaluate().value).toEqual(20)
		expect(c.unit).toBe('kg')
		expect(d.evaluate().value).toEqual(1)
		expect(d.unit).toBe('ratio')
	})

	it('simplification dans les multiplications - 3', async () => {
		const { a, e, f, h } = await yaml`
    a: 5% * 200 # 10
    e: 50% * 20% # 0.1
    f: 50% * 50% * 20% # 0.05
    h: 50% * 20% * 10 # 1
    `
		expect(a.evaluate().value).toEqual(10)
		expect(a.unit).toBe('ratio')
		expect(e.evaluate().value).toEqual(0.1)
		expect(e.unit).toBe('ratio')
		expect(f.evaluate().value).toEqual(0.05)
		expect(f.unit).toBe('ratio')
		expect(h.evaluate().value).toEqual(1)
		expect(h.unit).toBe('ratio')
	})

	it('simplify over exception', async () => {
		const { c } = await yaml`
    a: 20 %
    b:
      remplace: a
      valeur: 10%
    c: 100€ * a

    `
		expect(c.evaluate().value).toEqual(10)
		expect(c.unit).toBe('€')
	})

	it('simplify over product', async () => {
		const { a } = await yaml`
    a:
      produit:
        - 10€
        - 10%
    `
		expect(a.evaluate().value).toEqual(1)
		expect(a.unit).toBe('€')
	})

	it('le mécanisme produit se comporte comme la multiplication', async () => {
		const { a, b, c, d } = await yaml`
    a:
      produit:
        - 5%
        - 200
    b:
      produit:
        - 20
        - 5%
    c:
      produit:
        - 50%
        - 20%
    d:
      produit:
        - 50%
        - 50%
        - 20%
    `
		expect(a.evaluate().value).toEqual(10)
		expect(a.unit).toBe('ratio')
		expect(b.evaluate().value).toEqual(1)
		expect(b.unit).toBe('ratio')
		expect(c.evaluate().value).toEqual(0.1)
		expect(c.unit).toBe('ratio')
		expect(d.evaluate().value).toEqual(0.05)
		expect(d.unit).toBe('ratio')
	})
})
