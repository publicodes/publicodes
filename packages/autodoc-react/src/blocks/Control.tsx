import type { ButtonHTMLAttributes, ReactElement, ReactNode } from 'react'

/** Shared icon chrome for small page controls (fold, page link, edit toggle). */
export function ControlIcon({
	children,
}: {
	children: ReactNode
}): ReactElement {
	return (
		<svg
			className="publicodes-control__icon"
			viewBox="0 0 24 24"
			aria-hidden="true"
		>
			{children}
		</svg>
	)
}

/** Shared button chrome for small page controls. */
export function ControlButton({
	label,
	className,
	children,
	...props
}: {
	label: string
	className?: string
	children: ReactNode
} & Omit<
	ButtonHTMLAttributes<HTMLButtonElement>,
	'type' | 'aria-label' | 'title'
>): ReactElement {
	return (
		<button
			type="button"
			className={
				className ? `publicodes-control ${className}` : 'publicodes-control'
			}
			aria-label={label}
			title={label}
			{...props}
		>
			{children}
		</button>
	)
}
