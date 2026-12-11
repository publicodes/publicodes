import { describe, test, expect, beforeAll } from 'bun:test'
import { compilePublicodesToJS, p, TestPublicodes, yaml } from './compile'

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
				'00a38a62b99adadcc8b1d70023f749c3': {
					'-c6840802b288f3af441975e12cc3875e': 9,
				},
				'10abf6c7f2c16c679b3f7d350545fa68': {
					'-c6840802b288f3af441975e12cc3875e': 5,
				},
				'216ba178589c5bf6af6f62736b9d9c6c': {
					'-c6840802b288f3af441975e12cc3875e': 9,
				},
				'3995e1cfcf8c1666c35779e207459887': {
					'': 8,
				},
				'4993b6f5850367af3d444421a3409f9a': {
					'': 17,
				},
				'66949866d332f6ff155f582874dcd2a6': {
					'-c6840802b288f3af441975e12cc3875e': 9,
				},
				'7550cfb124972996fad946b6db00e232': {
					'': 4,
				},
				'861b8269b686ac199002e3c33e7d4bd9': {
					'-c6840802b288f3af441975e12cc3875e': 4,
				},
				'8885e743e306fba608d1f3dc1e89e1d0': {
					'': 2,
				},
				a50700c71e4a5e4b8d3094e40d0f00f9: {
					'': 4,
				},
				c6840802b288f3af441975e12cc3875e: {
					'': 9,
				},
				dee0cebdc71837b4e3099df2559493ab: {
					'': 4,
					'-c6840802b288f3af441975e12cc3875e': 4,
				},
				f1c85dfbb792a51d61ec1e9b20b6810d: {
					'': 17,
				},
				f98aa99f879b3a5eb3818948a9440837: {
					'': 17,
				},
			},
			value: 17,
		})
	})
})

describe('Evaluating a non-public parameter', () => {
	test('evaluates an exported parameter directly', async () => {
		const rules = await compilePublicodesToJS(
			`
sortie:
  public: oui
  valeur: entrée + 1

entrée:
  par défaut: 5
`,
			{ defaultToPublic: false },
		)
		expect(rules['entrée'].evaluate().value).toBe(5)
		expect(rules['entrée'].evaluate({ entrée: 10 }).value).toBe(10)
	})
})
