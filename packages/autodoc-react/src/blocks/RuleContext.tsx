import type {
	ContextBlockView,
	ContextEntryView,
	TraceValue,
} from '@publicodes/autodoc-core'
import { NOT_PROVIDED } from '@publicodes/autodoc-core'
import { useState, type ReactElement } from 'react'
import { useAutodocPage } from '../components/AutodocPageContext'
import { ControlButton, ControlIcon } from './Control'
import { ExplanationList } from './ExplanationList'
import { FoldControl } from './FoldControl'
import { RuleLink } from './RuleLink'
import { RulePageLink } from './RulePageLink'
import { Value } from './Value'

function ContextField({
	entry,
	modified,
	onChange,
	onClear,
}: {
	entry: ContextEntryView
	modified: boolean
	onChange: (address: string, value: TraceValue) => void
	onClear: (address: string) => void
}): ReactElement {
	const [draft, setDraft] = useState<string | null>(null)
	const isDefault = entry.state === 'par défaut' && !modified

	if (entry.type === 'boolean') {
		const checked = entry.value.state === 'value' && entry.value.value === true
		return (
			<span className="publicodes-value">
				<button
					type="button"
					role="switch"
					aria-checked={checked}
					aria-label={entry.name}
					className="publicodes-switch"
					onClick={() => onChange(entry.address, !checked)}
				>
					<span className="publicodes-switch__label">
						{checked ? 'oui' : 'non'}
					</span>
					<span className="publicodes-switch__track" aria-hidden="true">
						<span className="publicodes-switch__thumb" />
					</span>
				</button>
			</span>
		)
	}

	if (entry.type === 'number') {
		const rawNumber =
			entry.value.state === 'value' && typeof entry.value.value === 'number' ?
				String(entry.value.value)
			:	''
		const base = isDefault ? '' : rawNumber
		const placeholder =
			isDefault && rawNumber !== '' ? rawNumber
			: entry.state === 'non renseignée' ? NOT_PROVIDED
			: undefined
		const display = draft ?? base
		return (
			<span className="publicodes-value publicodes-context-input">
				<input
					type="text"
					inputMode="decimal"
					size={Math.max(5, display.length || (placeholder?.length ?? 5))}
					className="publicodes-context-input__field"
					data-modified={modified ? 'true' : undefined}
					aria-label={entry.name}
					placeholder={placeholder}
					value={display}
					onChange={(event) => {
						const raw = event.target.value
						setDraft(raw)
						const normalized = raw.trim().replace(',', '.')
						if (normalized === '') return
						const parsed = Number(normalized)
						if (Number.isFinite(parsed)) onChange(entry.address, parsed)
					}}
					onBlur={() => {
						if (draft === null) return
						const normalized = draft.trim().replace(',', '.')
						const parsed = Number(normalized)
						if (normalized === '' || !Number.isFinite(parsed)) {
							onClear(entry.address)
						}
						setDraft(null)
					}}
				/>
				{entry.unit !== undefined && (
					<span className="publicodes-context-input__unit">{entry.unit}</span>
				)}
			</span>
		)
	}

	if (entry.type === 'date') {
		const rawValue = entry.value.state === 'value' ? entry.value.value : null
		const base =
			rawValue instanceof Date && !Number.isNaN(rawValue.getTime()) ?
				rawValue.toISOString().slice(0, 10)
			: typeof rawValue === 'string' ? rawValue
			: ''
		const display = draft ?? base
		return (
			<span className="publicodes-value publicodes-context-input">
				<input
					type="date"
					className="publicodes-context-input__field"
					data-modified={modified ? 'true' : undefined}
					aria-label={entry.name}
					value={display}
					onChange={(event) => {
						const raw = event.target.value
						setDraft(raw)
						if (raw === '') return
						const parsed = new Date(raw)
						if (!Number.isNaN(parsed.getTime())) onChange(entry.address, parsed)
					}}
					onBlur={() => {
						if (draft === '') onClear(entry.address)
						setDraft(null)
					}}
				/>
			</span>
		)
	}

	const rawText =
		entry.value.state === 'value' && typeof entry.value.value === 'string' ?
			entry.value.value
		:	''
	const base = isDefault ? '' : rawText
	const placeholder =
		isDefault && rawText !== '' ? rawText
		: entry.state === 'non renseignée' ? NOT_PROVIDED
		: undefined
	const display = draft ?? base
	return (
		<span className="publicodes-value publicodes-context-input">
			<input
				type="text"
				size={Math.max(5, display.length || (placeholder?.length ?? 5))}
				className="publicodes-context-input__field"
				data-modified={modified ? 'true' : undefined}
				aria-label={entry.name}
				placeholder={placeholder}
				value={display}
				onChange={(event) => {
					const raw = event.target.value
					setDraft(raw)
					if (raw !== '') onChange(entry.address, raw)
				}}
				onBlur={() => {
					if (draft === '') onClear(entry.address)
					setDraft(null)
				}}
			/>
		</span>
	)
}

/**
 * The context the page is read in: the trail of stacked contexts, then the parameters the
 * computation read — written as the lines of a computation, because that is what they are,
 * one level up. The trail is also the way back: every step leads to the same rule, read one
 * context up.
 */
export function RuleContext({
	view,
}: {
	view: ContextBlockView
}): ReactElement | null {
	const { contextEditor } = useAutodocPage()
	const headerRow = view.equation.rows[0]
	const sheet = headerRow?.detail ?? null
	const empty = (sheet?.rows ?? []).length === 0
	if (empty) return null
	const current = view.crumbs.length - 1
	const editable = contextEditor?.editable === true
	const editing = editable && contextEditor.editing
	const foldedByAddress = new Map(
		(sheet?.rows ?? []).map((row) => [row.id, row.folded]),
	)
	const noteByAddress = new Map(
		(sheet?.rows ?? []).map((row) => [row.id, row.parameterNote ?? undefined]),
	)

	return (
		<section className="publicodes-rule-context">
			<h2>Contexte du calcul</h2>
			{current > 0 && (
				<nav className="publicodes-context-crumbs" aria-label="Contextes">
					<ol>
						{view.crumbs.map((crumb, index) => (
							<li key={crumb.stack || 'base'}>
								{index === current ?
									<span aria-current="page">{crumb.name}</span>
								:	<RuleLink address={crumb.rule} stack={crumb.stack}>
										{crumb.name}
									</RuleLink>
								}
							</li>
						))}
					</ol>
				</nav>
			)}
			{!editable ?
				<ExplanationList view={view.equation} />
			:	<div className="publicodes-equation">
					<div className="publicodes-block" data-sheet="true">
						<div className="publicodes-row publicodes-row--open">
							<span className="publicodes-row__gutter publicodes-row__gutter--label">
								<span className="publicodes-row__label publicodes-row__label--word">
									{headerRow.gutter}
								</span>
							</span>
							<span className="publicodes-row__term">
								<ControlButton
									label={editing ? 'Quitter l’édition' : 'Modifier le contexte'}
									aria-pressed={editing}
									onClick={contextEditor.toggleEditing}
								>
									<ControlIcon>
										{editing ?
											<>
												<path d="M18 6 6 18" />
												<path d="m6 6 12 12" />
											</>
										:	<>
												<path d="M12 20h9" />
												<path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z" />
											</>
										}
									</ControlIcon>
									{editing ? 'Quitter' : 'Modifier'}
								</ControlButton>
							</span>
							{sheet?.header != null && (
								<span className="publicodes-value">
									<span className="publicodes-row__label publicodes-row__label--word">
										{sheet.header}
									</span>
								</span>
							)}
							{!editing && headerRow.fold && (
								<FoldControl fold={headerRow.fold} />
							)}
						</div>
						{sheet && (
							<div
								className="publicodes-detail"
								data-open="true"
								data-table="true"
								data-static="true"
							>
								<div className="publicodes-equation">
									{view.entries.map((entry) => {
										const folded = foldedByAddress.get(entry.address) === true
										return (
											<div
												key={entry.address}
												className={
													'publicodes-row publicodes-row--flush' +
													(folded ? ' publicodes-row--folded' : '')
												}
											>
												<span
													className="publicodes-row__term"
													title={noteByAddress.get(entry.address)}
												>
													{entry.name}
													{entry.page && (
														<RulePageLink
															address={entry.page.address}
															name={entry.page.name}
														/>
													)}
												</span>
												{editing && !entry.bound ?
													<ContextField
														entry={entry}
														modified={entry.address in contextEditor.overrides}
														onChange={contextEditor.setOverride}
														onClear={contextEditor.clearOverride}
													/>
												:	<Value value={entry.value} />}
											</div>
										)
									})}
								</div>
							</div>
						)}
					</div>
				</div>
			}
		</section>
	)
}
