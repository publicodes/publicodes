import { describe, it, expect } from 'bun:test'
import { yaml } from '../compile'

describe('Remplace > multiple', () => {
	it('avec exclusif', async () => {
		const { x } = await yaml`
    a:
      applicable si: b > 3
      remplace:
        références à: c
        exclusif: oui
      valeur: 1
    b:
      remplace:
        références à: c
        exclusif: oui
      valeur: 2
    c:
    x: c
  `
		expect(x.evaluate().value).toBe(2)
	})

	it('avec exclusif erroné', async () => {
		const { x } = await yaml`
    a:
      remplace:
        références à: c
        exclusif: oui
      valeur: 1
    b:
      remplace:
        références à: c
        exclusif: oui
      valeur: 2
    c:
    x: c
  `
		expect(() => x.evaluate().value).toThrowError(
			'Exclusivity check: more than 1 applicable replacement b, a',
		)
	})

	it('avec exclusif, aucun applicable', async () => {
		const { x } = await yaml`
    a:
      applicable si: non
      remplace:
        références à: c
        exclusif: oui
      valeur: 1
    b:
      applicable si: non
      remplace:
        références à: c
        exclusif: oui
      valeur: 2
    c: 10
    x: c * 2
  `
		expect(x.evaluate().value).toBe(20)
	})

	it('avec exclusif, premier candidat déclaré applicable', async () => {
		const { x } = await yaml`
    a:
      remplace:
        références à: c
        exclusif: oui
      valeur: 1
    b:
      applicable si: non
      remplace:
        références à: c
        exclusif: oui
      valeur: 2
    c: 10
    x: c
  `
		expect(x.evaluate().value).toBe(1)
	})
})
