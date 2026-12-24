import { describe, it, expect } from 'bun:test'
import { yaml } from '../compile'

describe('Expressions > ratio', () => {
	it('division de deux mêmes unités donne un ratio', async () => {
		const { a } = await yaml`
a: 1€ / 1€
`
		expect(a.evaluate().value).toEqual(1)
		expect(a.unit).toBe('ratio')
	})

	it('un ratio multiplié par un scalaire reste un ratio', async () => {
		const { a } = await yaml`
a: 2 * (1€ / 1€)
`
		expect(a.evaluate().value).toEqual(2)
		expect(a.unit).toBe('ratio')
	})

	it('ratio + ratio est valide', async () => {
		const { a } = await yaml`
a: (1€ / 1€) + (2€ / 2€)
`
		expect(a.evaluate().value).toEqual(2)
		expect(a.unit).toBe('ratio')
	})

	it('nombre simple - ratio est une erreur', () => {
		return expect(yaml`
a: 1 - (1€ / 1€)
`).rejects.toThrowError('unités non compatibles')
	})

	it('pourcentage - ratio est une erreur (100% = 1)', () => {
		return expect(yaml`
a: 100% - (1€ / 1€)
`).rejects.toThrowError('unités non compatibles')
	})

	it('puissance puis addition avec un nombre simple reste valide', async () => {
		const { a } = await yaml`
a: 2**3 + 1
`
		expect(a.evaluate().value).toEqual(9)
	})

	it('ratio × 100% reste un ratio (multiplier par 100% = × 1)', async () => {
		const { a } = await yaml`
a: (3€ / 10€) * 100%
`
		expect(a.evaluate().value).toEqual(0.3)
		expect(a.unit).toBe('ratio')
	})

	it('(ratio × 100%) + pourcentage est une erreur', () => {
		return expect(yaml`
a: ((3€ / 10€) * 100%) + 10%
`).rejects.toThrowError('unités non compatibles')
	})
})
