import { execFileSync } from 'child_process'
import fs from 'fs'
import path from 'path'
import { describe, it, expect } from 'vitest'
import { CLIExecutor, runInDir } from '../cli-utils'
import { DEFAULT_BUILD_DIR } from '../../src'

const cli = new CLIExecutor()

describe('publicodes compile', () => {
	it('should compile with no arguments/flags', async () => {
		await runInDir('tmp', async (cwd) => {
			const { stdout } = await cli.execCommand('compile')
			expect(stdout).toContain('Compilation done.')
			expect(fs.existsSync(DEFAULT_BUILD_DIR)).toBe(true)
			expect(fs.existsSync(`${DEFAULT_BUILD_DIR}/index.js`)).toBe(true)
			expect(
				fs.existsSync(`${DEFAULT_BUILD_DIR}/${path.basename(cwd)}.model.json`),
			).toBe(true)
			expect(fs.existsSync(`${DEFAULT_BUILD_DIR}/index.d.ts`)).toBe(true)
		})
	})

	it('should export the compiled model from a scoped package in Node.js', async () => {
		await runInDir('tmp', async () => {
			fs.writeFileSync(
				'package.json',
				JSON.stringify({ name: '@example/payroll', type: 'module' }),
			)
			fs.mkdirSync('src')
			fs.writeFileSync('src/pay.publicodes', 'salary: 2500')

			const { code } = await cli.execCommand('compile')
			expect(code).toBe(0)

			// Import in Node itself so Vitest cannot transform the generated syntax.
			const output = execFileSync(
				process.execPath,
				[
					'--input-type=module',
					'--eval',
					`import rules from './${DEFAULT_BUILD_DIR}/index.js'
					process.stdout.write(JSON.stringify(rules))`,
				],
				{ encoding: 'utf8' },
			)
			const json = fs.readFileSync(
				`${DEFAULT_BUILD_DIR}/payroll.model.json`,
				'utf8',
			)
			expect(JSON.parse(output)).toEqual(JSON.parse(json))
		})
	})
})
