import { cleanup } from '@testing-library/react'
import { afterEach, vi } from 'vitest'

afterEach(() => {
	// force cleanup of the DOM after each test
	cleanup()
	vi.restoreAllMocks()
	if (vi.isFakeTimers()) {
		vi.clearAllTimers()
		vi.useRealTimers()
	}
})
