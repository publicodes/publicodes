#!/usr/bin/env node
import { spawnSync } from 'node:child_process'
import { createRequire } from 'node:module'
import { delimiter, dirname, join } from 'node:path'
import process from 'node:process'

const require = createRequire(import.meta.url)

const platformPackage = `@publicodes/cli-${process.platform}-${process.arch}`
const binaryName = process.platform === 'win32' ? 'compiler.exe' : 'compiler'

function resolveBinaryPath() {
	try {
		const packageJsonPath = require.resolve(`${platformPackage}/package.json`)
		return join(dirname(packageJsonPath), 'bin', binaryName)
	} catch {
		return undefined
	}
}

const binaryPath = resolveBinaryPath()

if (!binaryPath) {
	console.error(
		`publicodes: no prebuilt compiler available for ${process.platform}-${process.arch}. ` +
			`Expected optional dependency ${platformPackage} to be installed.`,
	)
	process.exit(1)
}

const env = {
	...process.env,
	PUBLICODESPATH:
		process.env.PUBLICODESPATH ??
		['./node_modules', 'node_modules'].join(delimiter),
}

const result = spawnSync(binaryPath, process.argv.slice(2), {
	env,
	stdio: 'inherit',
})

if (result.error) {
	console.error(
		`publicodes: failed to run ${binaryPath}: ${result.error.message}`,
	)
	process.exit(1)
}

if (result.signal) {
	process.kill(process.pid, result.signal)
}

process.exit(result.status ?? 1)
