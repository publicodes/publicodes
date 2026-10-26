import { describe, test, expect, beforeAll } from 'bun:test'
import { p, TestPublicodes, yaml } from './compile'

describe('Needed parameters', () => {
	let r: TestPublicodes
	beforeAll(async () => {
		r = await yaml`
params:
  avec:
    a:
      type: nombre
    b:
      type: nombre
    c:
      par défaut: oui

no parameters needed:
  valeur: 10

params a needed:
  valeur: params . a + 5

params a and b needed:
  valeur: params . a + params . b

conditionnal:
  valeur:
    variations:
      - si: params . c
        alors: params . a
      - sinon: params . b

with context:
  valeur: params a needed
  contexte:
    params . a: 4

with embeded context:
  valeur:
    somme:
      - params . a * 2
      - valeur: params a needed
        contexte:
          params . a: 4

with constant:
  valeur: constant + 2
  contexte:
    constant: 4
  avec:
   constant: 10
`
	})

	test('no parameters needed', () => {
		const result = r['no parameters needed'].evaluate()
		expect(result.needed).toEqual([])
		expect(result.missing).toEqual([])
	})

	test('params a needed', () => {
		const result = r['params a needed'].evaluate()
		expect(result.needed).toEqual(['params . a'])
		expect(result.missing).toEqual(['params . a'])

		const resultWithA = r['params a needed'].evaluate({
			'params . a': 3,
		})
		expect(resultWithA.needed).toEqual(['params . a'])
		expect(resultWithA.missing).toEqual([])
	})

	test('params a and b needed', () => {
		const result = r['params a and b needed'].evaluate()
		expect(result.needed).toEqual(['params . a', 'params . b'])
		expect(result.missing).toEqual(['params . a', 'params . b'])

		const resultWithA = r['params a and b needed'].evaluate({
			'params . a': 3,
		})
		expect(resultWithA.needed).toEqual(['params . a', 'params . b'])
		expect(resultWithA.missing).toEqual(['params . b'])
	})

	test('conditionnal', () => {
		const result = r.conditionnal.evaluate()
		expect(result.needed).toEqual(['params . c', 'params . a'])
		expect(result.missing).toEqual(['params . c', 'params . a'])

		const resultWithA = r.conditionnal.evaluate({
			'params . c': false,
		})
		expect(resultWithA.needed).toEqual(['params . c', 'params . b'])
		expect(resultWithA.missing).toEqual(['params . b'])
	})

	test('with context', () => {
		expect(r['with context'].evaluate()).toEqual({
			missing: [],
			needed: [],
			trace: {},
			value: 9,
		})
	})

	test('with embeded context', () => {
		expect(r['with embeded context'].evaluate()).toEqual({
			missing: ['params . a'],
			needed: ['params . a'],
			trace: {},
			value: p.NotDefined,
		})

		expect(r['with embeded context'].evaluate({ 'params . a': 4 })).toEqual({
			missing: [],
			needed: ['params . a'],
			trace: {},
			value: 17,
		})
	})

	test('with embeded context', () => {
		expect(r['with constant'].evaluate()).toEqual({
			missing: [],
			needed: [],
			trace: {},
			value: 6,
		})
	})

	test('with trace', () => {
		expect(
			r['with embeded context'].evaluate({ 'params . a': 4 }, { trace: true }),
		).toEqual({
			missing: [],
			needed: ['params . a'],
			trace: {
				'01e29767f7ce488dbba59a4e5631925e': {
					'': 17,
				},
				'10abf6c7f2c16c679b3f7d350545fa68': {
					'-2d63f9eeac17a00c7354400bc79525d5': 5,
				},
				'216ba178589c5bf6af6f62736b9d9c6c': {
					'-2d63f9eeac17a00c7354400bc79525d5': 9,
				},
				'2d63f9eeac17a00c7354400bc79525d5': {
					'': 9,
				},
				'3995e1cfcf8c1666c35779e207459887': {
				'1895674d36e8569705894b2f029b70a4': {
					'': 8,
				},
				'66949866d332f6ff155f582874dcd2a6': {
					'-2d63f9eeac17a00c7354400bc79525d5': 9,
				},
				'68a4895ed1434e4f3cfdda7bf2c32164': {
					'': 4,
					'-2d63f9eeac17a00c7354400bc79525d5': 4,
				},
				'7550cfb124972996fad946b6db00e232': {
					'': 4,
				},
				'861b8269b686ac199002e3c33e7d4bd9': {
					'-2d63f9eeac17a00c7354400bc79525d5': 4,
				},
				'8885e743e306fba608d1f3dc1e89e1d0': {
				'1d7e55ffacdb8389254bdebc7d7b988c': {
					'': 2,
				},
				'8ac0fa99bafa578baf1aa20634efdd8a': {
					'': 17,
				},
				a50700c71e4a5e4b8d3094e40d0f00f9: {
				'39b3251ee19960e2e3c238a224ae2287': {
					'-5d4c03eb5b788db0946631a4637269a0': 9,
				},
				'3c06d7acafdb25174872d39d496e86e3': {
					'': 4,
				},
				b09acab07de50de644cda6f301adc41f: {
					'-2d63f9eeac17a00c7354400bc79525d5': 9,
				'5d4c03eb5b788db0946631a4637269a0': {
					'': 9,
				},
				d7851224515b6fc4d4e1bcf05975f53e: {
				'62ccf9eee6e17a8653626817218f80c2': {
					'': 4,
				},
				'844889c6987f7e1d65b03803e136a2b3': {
					'-5d4c03eb5b788db0946631a4637269a0': 9,
				},
				ba7f9cea0b9d6e6002ccfd0584474da2: {
					'-5d4c03eb5b788db0946631a4637269a0': 5,
				},
				e964863e018a23430efdff97c7a84029: {
					'-5d4c03eb5b788db0946631a4637269a0': 4,
				},
				f87c628430ebc9eb918ffb04025cb4a8: {
					'': 17,
				},
			},
			value: 17,
		})
	})
})
