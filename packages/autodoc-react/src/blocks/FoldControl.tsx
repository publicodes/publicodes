import type { FoldView } from '@publicodes/autodoc-core'
import type { ReactElement } from 'react'
import { useAutodocPage } from '../components/AutodocPageContext'
import { ControlButton, ControlIcon } from './Control'

/**
 * Holds back the terms that had no effect on the value, and says how many. It sits
 * on the line it belongs to, past the row's right edge, in the empty margin: the
 * chevron points down to reveal the terms, up to hide them again.
 */
export function FoldControl({ fold }: { fold: FoldView }): ReactElement {
	const { toggleFold } = useAutodocPage()
	return (
		<ControlButton
			label={fold.label}
			className="publicodes-fold"
			aria-expanded={fold.expanded}
			onClick={() => toggleFold(fold.id, !fold.expanded)}
		>
			<ControlIcon>
				<path d="m7 6 5 5 5-5" />
				<path d="m7 13 5 5 5-5" />
			</ControlIcon>
			{!fold.expanded && (
				<span className="publicodes-fold__count">{fold.count}</span>
			)}
		</ControlButton>
	)
}
