import { describe, expect, it } from 'vitest'
import Engine from '../src/index'

describe('numeric scalar rules', () => {
	it.each([
		5e-7,
		-5e-7,
		1e21,
		Number.MIN_VALUE,
		-Number.MIN_VALUE,
		Number.MAX_VALUE,
	])('preserve %s without introducing a unit', (value) => {
		const engine = new Engine({ scalar: value, input: null })
		const evaluations = [
			engine.evaluate('scalar'),
			engine.evaluate(value),
			engine.setSituation({ input: value }).evaluate('input'),
		]

		for (const result of evaluations) {
			expect(result.nodeValue).toBe(value)
			expect(result.unit).toBeUndefined()
		}
		expect(engine.getRule('scalar').rawNode).toEqual({ valeur: value })
	})

	it('preserves ordinary scalar representations', () => {
		const engine = new Engine({ integer: -42, decimal: 1.25, zero: -0 })

		expect(engine.getRule('integer').rawNode).toEqual({ valeur: '-42' })
		expect(engine.getRule('decimal').rawNode).toEqual({ valeur: '1.25' })
		expect(engine.getRule('zero').rawNode).toEqual({ valeur: '0' })
		expect(engine.evaluate('zero').nodeValue).toBe(0)
	})
})
