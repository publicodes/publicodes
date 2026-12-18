import type { EquationView } from '@publicodes/autodoc-core'
import type { ReactElement } from 'react'
import { ExplanationList } from './ExplanationList'

/**
 * The replacements and applicability effects declared by this rule on other rules,
 * rendered with the same lines as a computation.
 */
export function RuleReplacements({
	view,
}: {
	view: EquationView
}): ReactElement | null {
	if (view.rows.length === 0) return null
	return (
		<section className="publicodes-rule-replacements">
			<h2>Remplacement et effets sur les autres règles</h2>
			<ExplanationList view={view} />
		</section>
	)
}
