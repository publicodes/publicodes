import { describe, expect, beforeAll, test } from 'bun:test'
import { TestPublicodes, yaml } from '../compile'

describe('Params > check allowed parameters', async () => {
	let a: TestPublicodes[string]
	const engine = await yaml`
a: b
b: 12
c: 20
`

	expect(() => engine['a'].evaluate({ c: 30 })).toThrowError(
		'Disallowed parameter c',
	)
})
