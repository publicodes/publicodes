import type { TraceValue } from '@publicodes/autodoc-core'
import type { ComponentType, PropsWithChildren, ReactNode } from 'react'
import {
	createContext,
	useCallback,
	useContext,
	useMemo,
	useState,
} from 'react'

/** What a host's link receives: which rule, under which stack, with what class. */
export interface AutodocLinkProps {
	rule: string
	stack: string
	/** The library's own class, so the host's element keeps the page's look. */
	className?: string
	children: ReactNode
}

/** Shared context editing state across pages under `<Autodoc>`. */
export interface ContextEditorState {
	editable: boolean
	editing: boolean
	overrides: Record<string, TraceValue>
	toggleEditing: () => void
	setOverride: (address: string, value: TraceValue) => void
	clearOverride: (address: string) => void
}

/** What the library needs from a site: how to lead to a rule, where its stack is written. */
interface AutodocLinks {
	Link?: ComponentType<AutodocLinkProps>
	stackFrom?: () => string
}

export interface AutodocProps extends AutodocLinks {
	/** Allows editing calculation context values in `RuleContext`, persisted across pages. */
	editableContext?: boolean
}

const LinksContext = createContext<AutodocLinks>({})
const EditorContext = createContext<ContextEditorState | null>(null)

export const useAutodocLinks = (): AutodocLinks => useContext(LinksContext)
export const useAutodocContextEditor = (): ContextEditorState | null =>
	useContext(EditorContext)

/**
 * The host's way of leading from a rule to another, set once for the whole site: an anchor,
 * a router link or a button, all the same to the library. The stack travels with the click,
 * so the target shows the computation the reader was reading.
 */
export function Autodoc({
	Link,
	stackFrom,
	editableContext = false,
	children,
}: PropsWithChildren<AutodocProps>) {
	const links = useMemo(() => ({ Link, stackFrom }), [Link, stackFrom])
	const [editing, setEditing] = useState(false)
	const [overrides, setOverrides] = useState<Record<string, TraceValue>>({})
	const toggleEditing = useCallback(() => setEditing((open) => !open), [])
	const setOverride = useCallback(
		(address: string, value: TraceValue) =>
			setOverrides((previous) => ({ ...previous, [address]: value })),
		[],
	)
	const clearOverride = useCallback(
		(address: string) =>
			setOverrides((previous) => {
				if (!(address in previous)) return previous
				const next = { ...previous }
				delete next[address]
				return next
			}),
		[],
	)
	const editor = useMemo<ContextEditorState>(
		() => ({
			editable: editableContext,
			editing,
			overrides,
			toggleEditing,
			setOverride,
			clearOverride,
		}),
		[
			editableContext,
			editing,
			overrides,
			toggleEditing,
			setOverride,
			clearOverride,
		],
	)
	return (
		<LinksContext.Provider value={links}>
			<EditorContext.Provider value={editor}>{children}</EditorContext.Provider>
		</LinksContext.Provider>
	)
}
