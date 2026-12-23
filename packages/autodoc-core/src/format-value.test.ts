import { afterAll, describe, it, expect, vi } from 'vitest'
import { formatValue } from './format-value'
import { NotApplicable, NotDefined } from './trace'

// Changing TZ inside a worker can leave its time zone unchanged. Set only
// the default zone of the native formatters created at module import.
const dateTimeFormat = vi.hoisted(() => {
	const Native = Intl.DateTimeFormat
	return vi
		.spyOn(Intl, 'DateTimeFormat')
		.mockImplementation(function (locales, options) {
			return new Native(locales, { timeZone: 'America/Martinique', ...options })
		})
})
afterAll(() => dateTimeFormat.mockRestore())

describe('formatValue', () => {
	describe('number', () => {
		it('formats a number', () => {
			expect(formatValue(42, { type: 'number' })).toBe('42')
		})

		it('formats a number with a unit', () => {
			expect(formatValue(1500, { type: 'number', unit: '€' })).toBe('1 500 €')
		})

		it('handles zero', () => {
			expect(formatValue(0, { type: 'number' })).toBe('0')
		})
	})

	describe('text', () => {
		it('formats text as-is', () => {
			expect(formatValue('bonjour', { type: 'text' })).toBe('bonjour')
		})
	})

	describe('boolean', () => {
		it('formats true as oui', () => {
			expect(formatValue(true, { type: 'boolean' })).toBe('oui')
		})

		it('formats false as non', () => {
			expect(formatValue(false, { type: 'boolean' })).toBe('non')
		})
	})

	describe('date', () => {
		it('keeps the calendar day west of UTC', () => {
			const day = new Date('2024-01-01')
			expect(formatValue(day, { type: 'date' })).toBe('01/01/2024')
			expect(formatValue(day, { type: 'text' })).toBe('01/01/2024')
		})

		it('keeps the day and month of ISO literals', () => {
			expect(formatValue('2024-02-29', { type: 'date' })).toBe('29/02/2024')
			expect(formatValue('2024-03', { type: 'date' })).toBe('01/03/2024')
		})

		it('uses the local day for instants away from UTC midnight', () => {
			expect(new Intl.DateTimeFormat().resolvedOptions().timeZone).toBe(
				'America/Martinique',
			)
			const instant = new Date('2024-06-01T00:00:00.001Z')
			expect(formatValue(instant, { type: 'date' })).toBe('31/05/2024')
		})

		it('treats UTC midnight as a calendar day only for Date objects', () => {
			const timestamp = '2024-06-01T00:00:00Z'
			expect(formatValue(timestamp, { type: 'date' })).toBe('31/05/2024')
			expect(formatValue(new Date(timestamp), { type: 'date' })).toBe(
				'01/06/2024',
			)
		})
	})

	describe('absence', () => {
		it('names NotDefined in full', () => {
			expect(formatValue(NotDefined, { type: 'number' })).toBe('non défini')
		})

		it('names NotApplicable as a dash', () => {
			expect(formatValue(NotApplicable, { type: 'text' })).toBe('-')
		})
	})
})
