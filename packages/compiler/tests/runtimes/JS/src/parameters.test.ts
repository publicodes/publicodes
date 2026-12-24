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
				'01e29767f7ce488dbba59a4e5631925e': {
					'': 17,
				},
				'0ed5b53cb2753a0faa5f2bc527de337b': {
					'-2d63f9eeac17a00c7354400bc79525d5': 4,
				},
				'2675ea3d44a1313d2e6804d498ee1eea': {
					'': 2,
				},
				'2d63f9eeac17a00c7354400bc79525d5': {
					'': 9,
				},
				'36afc00ebb1b01aa763355e9702b53a4': {
					'': 4,
				},
				'4d7ebcb2270a53a1aa48b1e8af51f1a5': {
					'-2d63f9eeac17a00c7354400bc79525d5': 5,
				},
				'68a4895ed1434e4f3cfdda7bf2c32164': {
					'': 4,
					'-2d63f9eeac17a00c7354400bc79525d5': 4,
				},
				'7a8dbdc2bd4b7836e0e210b0bf74599c': {
					'-2d63f9eeac17a00c7354400bc79525d5': 9,
				},
				'7b939aa0731f1d4c245ee89baafcb3be': {
					'': 4,
				},
				'8ac0fa99bafa578baf1aa20634efdd8a': {
					'': 17,
				},
				b09acab07de50de644cda6f301adc41f: {
					'-2d63f9eeac17a00c7354400bc79525d5': 9,
				},
				d7851224515b6fc4d4e1bcf05975f53e: {
					'': 17,
				},
				e3db437063c464e464e5318060fa738c: {
					'': 8,
				},
				e6e16368ead80cd3d2f73a8c768287be: {
					'-2d63f9eeac17a00c7354400bc79525d5': 9,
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

	test('evaluates an exported parameter directly when it is replaced', async () => {
		const rules = await compilePublicodesToJS(
			`
sortie:
  public: oui
  valeur: entrée + 1

entrée:
  par défaut: 5

entrée exn:
  applicable si: oui
  remplace: entrée
  valeur: 10
`,
			{ defaultToPublic: false },
		)
		expect(rules['entrée'].evaluate().value).toBe(10)
		expect(rules['sortie'].evaluate().value).toBe(11)
		expect(rules['entrée'].evaluate({ entrée: 20 }).value).toBe(10)
	})
})
