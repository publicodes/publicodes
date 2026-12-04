import { describe, expect, test } from 'bun:test'
import { yaml } from '../compile'

describe('Mécanisme > inversion numérique', () => {
	test('simple', async () => {
		const engine = await yaml`
a: b
b: 12
c: 20
`

		expect(() => engine['a'].evaluate({ c: 30 })).toThrowError(
			'Forbidden parameter c',
		)
	})
})
