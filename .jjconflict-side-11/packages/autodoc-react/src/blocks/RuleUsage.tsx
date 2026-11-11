import type { OperandView } from '@publicodes/autodoc-core'
import type { ReactElement } from 'react'
import { RuleLink } from './RuleLink'
import { Value } from './Value'

/**
 * The results whose computation needs this rule: a direct link to each result's
 * page alongside its evaluated value, without inline unfolding.
 */
export function RuleUsage({
	rows,
}: {
	rows: OperandView[]
}): ReactElement | null {
	if (rows.length === 0) return null
	return (
		<section className="publicodes-rule-usage">
			<h2>Cette valeur est utilisée dans les calculs suivants</h2>
			<div className="publicodes-equation">
				{rows.map((row) => (
					<div key={row.id} className="publicodes-row publicodes-row--flush">
						<span className="publicodes-row__term">
							{row.address !== null ?
								<RuleLink address={row.address}>{row.label}</RuleLink>
							:	row.label}
						</span>
						<Value value={row.value} />
					</div>
				))}
			</div>
		</section>
	)
}
