import { describe, expect, it } from 'vitest'
import { NotDefined, NotApplicable, type Trace } from '../../trace'
import { projectRule, projectContextBlock } from '../index'
import {
	adjustment,
	binary,
	build,
	constant,
	context,
	expr,
	notDefined,
	numberType,
	ref,
	sum,
	variations,
	wrappedValue,
} from '../../test-helpers/fixtures'

describe('abatement', () => {
	it.each([
		[3, 17],
		[25, 0],
	])(
		'shows the deduction of %i even when it exhausts the input',
		(amount, net) => {
			const ast = build({
				input: notDefined(),
				result: {
					unit: 'kg',
					value: expr(ref('input')),
					chain: [adjustment('abatement', expr(constant(amount)))],
				},
			})
			const trace = { result: { '': 20 }, 'result.abatement': { '': net } }
			const eq = projectRule(ast, 'result', { evaluation: { trace } }).equation
			expect(eq?.result.value).toBe(net)
			expect(eq?.rows[1]).toMatchObject({
				gutter: 'abattement',
				modifier: true,
				folded: false,
				value: { text: `${amount} kg` },
			})
		},
	)

	it('keeps the deduction in the summary of a sum', () => {
		const ast = build({
			input: notDefined(),
			result: {
				unit: 'kg',
				value: sum(expr(ref('input')), expr(constant(4))),
				chain: [adjustment('abatement', expr(constant(2)))],
			},
		})
		expect(projectRule(ast, 'result').equation?.inlineTerm).toContain(
			'abattement de 2 kg',
		)
	})

	it('summarises the capped deduction only when its result is known', () => {
		const ast = build({
			result: {
				unit: 'kg',
				value: expr(constant(100)),
				chain: [
					adjustment(
						'abatement',
						wrappedValue(
							expr(constant(20)),
							adjustment('floor', expr(constant(5))),
							adjustment('ceiling', expr(constant(10))),
						),
					),
				],
			},
		})
		const summary = (trace?: Trace) =>
			projectRule(ast, 'result', trace ? { evaluation: { trace } } : {})
				.equation?.inlineTerm
		expect(summary()).toBe('100 kg après abattement')
		const trace = {
			'result.abatement.value.inner': { '': 20 },
			'result.abatement.value.floor': { '': 20 },
		}
		expect(summary(trace)).toBe('100 kg après abattement')
		expect(
			summary({
				...trace,
				'result.abatement.value.ceiling': { '': 10 },
				'result.abatement': { '': 90 },
			}),
		).toBe('100 kg après abattement de 10 kg')
	})

	it('looks through a type declaration but stops at a nested ceiling', () => {
		const ast = build({
			net: {
				unit: 'kg',
				value: expr(constant(100)),
				chain: [
					adjustment(
						'abatement',
						wrappedValue(
							wrappedValue(
								expr(constant(18)),
								adjustment('ceiling', expr(constant(7))),
							),
							numberType(),
						),
					),
				],
			},
		})
		const trace: Trace = { 'net.abatement.value.inner.inner': { '': 18 } }
		const summary = () =>
			projectRule(ast, 'net', { evaluation: { trace } }).equation?.inlineTerm
		expect(summary()).toBe('100 kg après abattement')
		trace['net.abatement.value.inner.ceiling'] = { '': 7 }
		expect(summary()).toBe('100 kg après abattement de 7 kg')
	})

	it('does not present an intermediate value as the applied deduction', () => {
		const ast = build({
			net: {
				value: expr(constant(100)),
				chain: [
					adjustment(
						'abatement',
						wrappedValue(
							expr(constant(20)),
							adjustment('floor', expr(constant(5))),
							adjustment('ceiling', expr(constant(10))),
						),
					),
				],
			},
		})
		const trace = {
			'net.abatement.value.inner': { '': 20 },
			'net.abatement.value.floor': { '': 20 },
			'net.abatement': { '': 90 },
		}
		const eq = projectRule(ast, 'net', {
			context: {},
			evaluation: { trace },
		}).equation
		expect(eq?.result.value).toBe(90)
		expect(eq?.rows.find((r) => r.gutter === 'abattement')?.value.state).toBe(
			'absent',
		)
	})

	it.each([
		['ceiling', 7],
		['floor', 30],
	] as const)('uses the base after its inner %s', (kind, base) => {
		const inner = wrappedValue(
			expr(constant(18)),
			adjustment(kind, expr(constant(base))),
		)
		const ast = build({
			net: sum(
				wrappedValue(inner, adjustment('abatement', expr(constant(2)))),
				expr(constant(1)),
			),
		})
		const trace: Trace = {
			['net.0.inner.' + kind]: { '': base },
			'net.0.abatement': { '': base - 2 },
		}
		const view = projectRule(ast, 'net', { evaluation: { trace } })
		expect(view.equation?.rows[0].label).toBe(
			String(base) + ' € après abattement de 2 €',
		)
		expect(projectRule(ast, 'net').equation?.rows[0].label).not.toContain(
			'18 €',
		)
	})

	it.each([
		['ceiling', 10, 15],
		['floor', 30, 35],
	] as const)(
		'uses the sum after applying a %s to its first term',
		(kind, bound, amount) => {
			const part = wrappedValue(
				expr(constant(20)),
				adjustment(kind, expr(constant(bound))),
			)
			const ast = build({
				net: {
					value: expr(constant(100)),
					chain: [adjustment('abatement', sum(part, expr(constant(5))))],
				},
			})
			const trace: Trace = {
				['net.abatement.value.0.' + kind]: { '': bound },
				'net.abatement': { '': 100 - amount },
			}
			const view = () =>
				projectRule(ast, 'net', { evaluation: { trace } }).equation
			expect(view()?.inlineTerm).toBe('100 € après abattement')
			expect(view()?.rows[1].value.state).toBe('absent')
			trace['net.abatement.value'] = { '': amount }
			expect(view()?.inlineTerm).toBe(`100 € après abattement de ${amount} €`)
			expect(view()?.rows[1]).toMatchObject({
				label: 'détail',
				value: { value: amount },
			})
		},
	)

	it('uses the computed base before the deduction and omits it after another bound', () => {
		const basis = sum(
			wrappedValue(
				expr(constant(100)),
				adjustment('ceiling', expr(constant(80))),
			),
			expr(constant(20)),
		)
		const net = wrappedValue(basis, adjustment('abatement', expr(constant(10))))
		const ast = build({
			total: sum(
				net,
				wrappedValue(net, adjustment('ceiling', expr(constant(70)))),
			),
		})
		const trace = {
			'total.0.inner': { '': 100 },
			'total.0.inner.0.ceiling': { '': 80 },
			'total.0.abatement': { '': 90 },
			'total.1.inner.inner': { '': 100 },
			'total.1.inner.inner.0.ceiling': { '': 80 },
			'total.1.inner.abatement': { '': 90 },
			'total.1.ceiling': { '': 70 },
		}
		const rows = projectRule(ast, 'total', { evaluation: { trace } }).equation
			?.rows
		expect(rows?.map((row) => row.label)).toEqual([
			'100 € après abattement de 10 €',
			'après abattement de 10 €',
		])
	})

	it.each(['%', 'kg'])(
		'uses the declared %s for the final context value',
		(unit) => {
			const ast = build({
				x: notDefined(),
				net: { unit: 'kg', value: expr(constant(200)) },
				choice: {
					unit,
					value: variations(
						[
							{
								if: expr(binary('gt', ref('x'), constant(0))),
								then: expr(constant(10)),
							},
						],
						expr(constant(5)),
					),
					chain: [numberType(), context({ x: expr(constant(1)) })],
				},
			})
			const {
				value_mechanism,
				chained_mechanisms: [declaration, binding],
			} = ast.choice
			// The compiler puts the unit on the declaration, not on the enum-valued context.
			ast.net.chained_mechanisms.push({
				kind: 'abatement',
				type: 'number',
				id: 'deduction',
				position: ast.net.position,
				unit: 'kg',
				parameters: {
					value_mechanism: { ...value_mechanism, type: 'enum' },
					chained_mechanisms: [declaration, { ...binding, type: 'enum' }],
				},
			})
			const trace: Trace = {
				choice: { '-choice.context': 10 },
				'choice.context': {},
				deduction: { '': unit === '%' ? 180 : 190 },
			}
			const read = () =>
				projectRule(ast, 'net', { context: {}, evaluation: { trace } }).equation
			const cell = () =>
				read()?.rows.find((row) => row.gutter === 'abattement')?.value
			expect(cell()?.state).toBe('absent')
			expect(read()?.inlineTerm).toBe('200 kg après abattement')
			for (const value of [10, 0]) {
				trace['choice.context'][''] = value
				expect(cell()?.text).toBe(`${value} ${unit}`)
				expect(read()?.inlineTerm).toBe(
					`200 kg après abattement de ${value} ${unit}`,
				)
			}
			trace['choice.context'][''] = NotDefined
			expect(cell()?.state).toBe('not_defined')
			trace['choice.context'][''] = NotApplicable
			expect(cell()?.state).toBe('not_applicable')
		},
	)

	it.each(['%', 'kg'])('keeps the declared %s on a named deduction', (unit) => {
		const ast = build({
			net: { unit: 'kg', value: expr(constant(200)) },
		})
		// The compiler puts the unit on the declaration around the enum reference.
		const position = ast.net.position
		const base = { type: 'enum', position } as const
		ast.remise = {
			...base,
			id: 'remise',
			value_mechanism: { ...base, kind: 'not_defined', id: 'input' },
			chained_mechanisms: [],
		}
		ast.net.chained_mechanisms.push({
			kind: 'abatement',
			id: 'netValue',
			type: 'number',
			unit: 'kg',
			position,
			parameters: {
				value_mechanism: {
					...base,
					kind: 'expr',
					id: 'choice',
					parameters: {
						...base,
						kind: 'ref',
						id: 'site',
						parameters: { rule: 'remise' },
					},
				},
				chained_mechanisms: [
					{
						kind: 'type_def',
						id: 'declared',
						type: 'number',
						unit,
						position,
						parameters: { type: 'number' },
					},
				],
			},
		})
		const trace: Trace = { site: {} }
		const read = () =>
			projectRule(ast, 'net', { context: {}, evaluation: { trace } }).equation
		const cell = () => read()?.rows.find((row) => row.gutter === 'abattement')
		expect(cell()?.value.state).toBe('absent')
		for (const value of [10, 0, 0.0003]) {
			trace.site[''] = value
			expect(read()?.inlineTerm).toBe('200 kg après abattement de Remise')
			expect(cell()).toMatchObject({
				label: 'Remise',
				address: 'remise',
				value: { value, text: String(value).replace('.', ',') + ' ' + unit },
			})
		}
		trace.site[''] = NotDefined
		expect(cell()?.value.state).toBe('not_defined')
		trace.site[''] = NotApplicable
		expect(cell()?.value.state).toBe('not_applicable')
	})

	it('keeps the name of a simple deduction', () => {
		const ast = build({
			rate: notDefined(),
			net: {
				value: expr(constant(100)),
				chain: [adjustment('abatement', expr(ref('rate')))],
			},
		})
		expect(projectRule(ast, 'net').equation?.inlineTerm).toContain(
			'abattement de Rate',
		)
	})

	it('applies the floor after the deduction, in either source order', () => {
		const floor = adjustment('floor', expr(constant(19)))
		const reduction = adjustment('abatement', expr(constant(2)))
		for (const chain of [
			[floor, reduction],
			[reduction, floor],
		]) {
			const ast = build({
				result: { unit: 'kg', value: expr(constant(20)), chain },
			})
			const trace = {
				result: { '': 20 },
				'result.abatement': { '': 18 },
				'result.floor': { '': 19 },
			}
			const eq = projectRule(ast, 'result', { evaluation: { trace } }).equation
			expect(eq?.result.value).toBe(19)
			expect(
				eq?.rows.filter((row) => !row.folded).map((row) => row.gutter),
			).toEqual(['=', 'abattement', 'plancher'])
		}
	})
})

describe('effective local rates', () => {
	it.each([
		{ raw: 0.0001, expected: '0,0001 %' },
		{ raw: 0, expected: '0 %' },
		{ raw: 0.0001, floor: 0.0002, expected: '0,0002 %' },
		{ raw: 0.0001, typed: true, expected: '0,0001 %' },
		{ raw: 0.0001, typed: true, floor: 0.0002, expected: '0,0002 %' },
	])(
		'reads an untraced value wrapper as $expected (case %#)',
		({ raw, floor, typed, expected }) => {
			const rate = wrappedValue(
				expr(constant(raw)),
				...(typed ? [numberType()] : []),
				...(floor === undefined ?
					[]
				:	[adjustment('floor', expr(constant(floor)))]),
			)
			const ast = build({
				rate: { value: notDefined(), unit: '%' },
				net: {
					unit: 'kg',
					value: expr(constant(1000000)),
					chain: [
						adjustment('abatement', expr(ref('rate'))),
						context({ rate }),
					],
				},
			})
			const stack = '-net.context'
			const trace: Trace = {
				'net.context.rate.inner': { '': raw },
				'net.abatement.value.expr': { [stack]: floor ?? raw },
			}
			if (floor !== undefined) trace['net.context.rate.floor'] = { '': floor }
			const inputs: Record<string, number>[] = [{ rate: 2 }, {}]
			for (const supplied of inputs) {
				const options = { context: supplied, evaluation: { trace } }
				const view = projectRule(ast, 'net', {
					...options,
					expanded: new Set(['rate']),
				})
				const deduction = view.equation?.rows.find(
					(row) => row.gutter === 'abattement',
				)
				const panel = projectContextBlock(ast, 'net', {
					...options,
					contextStackId: stack,
				})
				expect(deduction?.detail?.rows[0].value.text).toBe(expected)
				expect(panel.equation.rows[0].detail?.rows[0].value.text).toBe(expected)
			}
		},
	)

	it.each([
		{ value: NotDefined, state: 'not_defined' },
		{ value: NotApplicable, state: 'not_applicable' },
	])(
		'retains the $state binding instead of the supplied rate',
		({ value, state }) => {
			const ast = build({
				rate: notDefined(),
				source: notDefined(),
				net: {
					value: expr(ref('rate')),
					chain: [context({ rate: wrappedValue(expr(ref('source'))) })],
				},
			})
			const trace = { 'net.context.rate.inner': { '': value } }
			const options = { context: { rate: 2 }, evaluation: { trace } }
			const view = projectRule(ast, 'net', {
				...options,
				expanded: new Set(['rate']),
			})
			const panel = projectContextBlock(ast, 'net', {
				...options,
				contextStackId: '-net.context',
			})
			expect(view.equation?.rows[0].detail?.rows[0].value.state).toBe(state)
			expect(panel.equation.rows[0].detail?.rows[0].value.state).toBe(state)
		},
	)

	it.each([
		[0, '0 %'],
		[0.0002, '0,0002 %'],
		[0.0015, '0,0015 %'],
	] as const)(
		'shows a bound rate of %s on the caller and the linked rule',
		(rate, expected) => {
			const ast = build({
				rate: { value: notDefined(), unit: '%' },
				net: {
					value: expr(constant(1000000)),
					chain: [adjustment('abatement', expr(ref('rate')))],
				},
				outer: {
					value: expr(ref('net')),
					chain: [context({ rate: wrappedValue(expr(constant(rate))) })],
				},
			})
			const stack = '-outer.context'
			const trace: Trace = {
				'outer.context.rate.inner': { '': rate },
				[ast.rate.value_mechanism.id]: { [stack]: rate },
			}
			const options = { context: {}, evaluation: { trace } }
			const local = projectRule(ast, 'outer', options).equation?.rows.find(
				(row) => row.gutter === 'contexte',
			)
			expect(local?.detail?.rows[0].value.text).toBe(expected)
			const linked = projectRule(ast, 'rate', {
				...options,
				contextStackId: stack,
			})
			expect(linked.answer?.value.text).toBe(expected)
			expect(linked.equation?.rows[0].value.text).toBe(expected)
			for (const name of ['outer', 'net', 'rate']) {
				const panel = projectContextBlock(ast, name, {
					...options,
					contextStackId: stack,
				})
				expect(panel.equation.rows[0].detail?.rows[0].value.text).toBe(expected)
			}
		},
	)

	it('keeps a local percentage consistent when the caller returns it directly', () => {
		const ast = build({
			rate: { value: notDefined(), unit: '%' },
			copy: {
				unit: '%',
				value: expr(ref('rate')),
				chain: [context({ rate: wrappedValue(expr(constant(0.0001))) })],
			},
		})
		const trace: Trace = {
			'copy.context.rate.inner': { '': 0.0001 },
			'copy.context': { '': 0.0001 },
			copy: { '-copy.context': 0.0001 },
			'copy.expr': { '-copy.context': 0.0001 },
		}
		const view = projectRule(ast, 'copy', {
			context: {},
			evaluation: { trace },
		})
		expect(view.answer?.value.text).toBe('0,0001 %')
		expect(
			view.equation?.rows.find((r) => r.address === 'rate')?.value.text,
		).toBe('0,0001 %')
	})

	it.each([
		[0, '0 %'],
		[0.0003, '0,0003 %'],
		[0.125, '0,125 %'],
	] as const)('keeps the supplied source of a local rate at %s', (z, text) => {
		const ast = build({
			x: { unit: '%', value: notDefined() },
			z: { unit: '%', value: notDefined() },
			cash: { unit: '€', value: notDefined() },
			outer: {
				value: expr(ref('x')),
				parameters: ['z', 'cash'],
				chain: [context({ x: wrappedValue(expr(ref('z'))) })],
			},
		})
		const trace = { 'outer.context.x.inner': { '': z } }
		const panel = projectContextBlock(ast, 'outer', {
			context: { z, cash: 0.125 },
			evaluation: { trace },
			contextStackId: '-outer.context',
		})
		const rows = panel.equation.rows[0].detail?.rows
		expect(rows?.find((r) => r.address === 'x')?.value.text).toBe(text)
		expect(rows?.find((r) => r.address === 'z')?.value.text).toBe(text)
		expect(rows?.find((r) => r.address === 'cash')?.value.text).toBe('0,13 €')
	})

	it('does not resurrect a shadowed input when a binding is missing its final trace', () => {
		const ast = build({
			rate: { value: notDefined(), unit: '%' },
			net: {
				value: expr(ref('rate')),
				chain: [
					context({
						rate: wrappedValue(
							expr(constant(1)),
							adjustment('floor', expr(constant(3))),
						),
					}),
				],
			},
		})
		const opts = {
			context: { rate: 2 },
			evaluation: { trace: { 'net.context.rate.inner': { '': 1 } } },
		}
		const local = projectRule(ast, 'net', opts).equation?.rows.find(
			(r) => r.gutter === 'contexte',
		)
		const inside = { ...opts, contextStackId: '-net.context' }
		const panel = projectContextBlock(ast, 'net', inside)
		expect(local?.detail?.rows[0].value.state).toBe('absent')
		expect(local?.detail?.rows[0].control).toBe('term')
		expect(panel.equation.rows[0].detail?.rows[0].value.state).toBe('absent')
		const rate = projectRule(ast, 'rate', inside)
		expect(rate.answer?.value.state).toBe('absent')
		expect(rate.equation?.rows[0].value.state).toBe('absent')
		expect(
			projectRule(ast, 'rate', { context: {} }).equation?.rows[0].value.state,
		).toBe('not_defined')
	})

	it('reads the rate at the caller stack when opening a linked rule', () => {
		const ast = build({
			rate: { value: notDefined(), unit: '%' },
			net: {
				value: expr(constant(1000000)),
				chain: [adjustment('abatement', expr(ref('rate')))],
			},
			outer: {
				value: expr(ref('net')),
				chain: [context({ rate: wrappedValue(expr(constant(0.0001))) })],
			},
		})
		const trace = {
			'outer.context.rate.inner': { '': 0.0001, '-outer.context': 2 },
		}
		const view = projectRule(ast, 'net', {
			contextStackId: '-outer.context',
			context: { rate: 2 },
			evaluation: { trace },
			expanded: new Set(['rate']),
		})
		const deduction = view.equation?.rows.find(
			(row) => row.gutter === 'abattement',
		)
		expect(deduction?.detail?.rows[0].value.text).toBe('0,0001 %')
	})
})
