import type * as Ast from '../ast'

const SEPARATOR = ' › '

/** A rule's name reads as a name: its first letter is a capital. */
export const capitalizeFirst = (name: string): string =>
	name.charAt(0).toLocaleUpperCase('fr-FR') + name.slice(1)

export const leafName = (dottedName: string): string => {
	const parts = dottedName.split(' . ')
	return parts[parts.length - 1]
}

interface PrefixPart {
	readonly address: string
	readonly title: string
}

export interface DisambiguatedName {
	readonly base: string
	readonly prefixes: readonly PrefixPart[]
}

const ancestorsOf = (
	address: string,
	rawTitle: (address: string) => string,
): PrefixPart[] => {
	const parts = address.split(' . ')
	const ancestors: PrefixPart[] = []
	for (let i = parts.length - 1; i > 0; i--) {
		const ancestor = parts.slice(0, i).join(' . ')
		ancestors.push({ address: ancestor, title: rawTitle(ancestor) })
	}
	return ancestors
}

const keyOf = (prefixes: readonly PrefixPart[]): string =>
	prefixes.map((p) => p.title).join('\0')

function resolveGroup(
	group: readonly string[],
	startDepth: number,
	ancestors: ReadonlyMap<string, readonly PrefixPart[]>,
): Map<string, PrefixPart[]> {
	if (group.length <= 1) return new Map(group.map((a) => [a, []]))
	const maxLen = Math.max(
		...group.map((address) => ancestors.get(address)?.length ?? 0),
	)
	let depth = startDepth
	while (depth < maxLen) {
		const distinct = new Set(
			group.map((address) => ancestors.get(address)?.[depth]?.title),
		)
		if (distinct.size > 1) break
		depth++
	}
	if (depth >= maxLen) return new Map(group.map((a) => [a, []]))

	const buckets = new Map<string | undefined, string[]>()
	for (const address of group) {
		const title = ancestors.get(address)?.[depth]?.title
		const bucket = buckets.get(title)
		if (bucket) bucket.push(address)
		else buckets.set(title, [address])
	}

	const subResults = new Map<string | undefined, Map<string, PrefixPart[]>>()
	for (const [title, members] of buckets) {
		subResults.set(title, resolveGroup(members, depth + 1, ancestors))
	}

	// Compte chaque préfixe possible (avec ou sans `parent`) pour ne retirer un
	// parent intermédiaire que s'il ne crée aucune collision avec les autres groupes.
	const outcomeCounts = new Map<string, number>()
	const bump = (prefixes: readonly PrefixPart[]) => {
		const k = keyOf(prefixes)
		outcomeCounts.set(k, (outcomeCounts.get(k) ?? 0) + 1)
	}
	for (const [title, members] of buckets) {
		const sub = subResults.get(title)!
		for (const address of members) {
			const inner = sub.get(address)!
			const parent = ancestors.get(address)?.[depth]
			if (members.length === 1 || parent === undefined) {
				bump(parent !== undefined ? [...inner, parent] : inner)
			} else {
				bump(inner)
				bump([...inner, parent])
			}
		}
	}

	const result = new Map<string, PrefixPart[]>()
	for (const [title, members] of buckets) {
		const sub = subResults.get(title)!
		const dropParent =
			members.length > 1 &&
			title !== undefined &&
			members.every((address) => {
				const inner = sub.get(address)!
				return inner.length > 0 && outcomeCounts.get(keyOf(inner)) === 1
			})
		for (const address of members) {
			const inner = sub.get(address)!
			const parent = ancestors.get(address)?.[depth]
			result.set(
				address,
				!dropParent && parent !== undefined ? [...inner, parent] : inner,
			)
		}
	}
	return result
}

/**
 * Formats a disambiguated name, omitting any parent prefix whose rule is
 * already present in `scope` (e.g. already unfolded above the current row).
 */
export const formatDisambiguated = (
	entry: DisambiguatedName,
	scope?: readonly string[],
): string => {
	const visible =
		scope === undefined || scope.length === 0 ?
			entry.prefixes
		:	entry.prefixes.filter((prefix) => !scope.includes(prefix.address))
	return visible.length > 0 ?
			[...visible.map((prefix) => prefix.title), entry.base].join(SEPARATOR)
		:	entry.base
}

/**
 * Computes stable disambiguated display names for a set of rule addresses.
 * When two rules share the same base title, records the closest differing
 * parent title(s) with their address.
 */
export function disambiguateNames(
	addresses: readonly string[],
	rawTitle: (address: string) => string,
): Map<string, DisambiguatedName> {
	const byBase = new Map<string, string[]>()
	for (const address of addresses) {
		const base = rawTitle(address)
		const group = byBase.get(base)
		if (group) group.push(address)
		else byBase.set(base, [address])
	}

	const entries = new Map<string, DisambiguatedName>()
	for (const [base, group] of byBase) {
		if (group.length === 1) {
			entries.set(group[0], { base, prefixes: [] })
			continue
		}
		const ancestors = new Map(
			group.map((address) => [address, ancestorsOf(address, rawTitle)]),
		)
		const resolved = resolveGroup(group, 0, ancestors)
		for (const address of group) {
			entries.set(address, { base, prefixes: resolved.get(address)! })
		}
	}
	return entries
}

const astNamesCache = new WeakMap<
	Ast.PublicodeAST,
	Map<string, DisambiguatedName>
>()

const rawTitleOf = (ast: Ast.PublicodeAST, dottedName: string): string =>
	capitalizeFirst(ast[dottedName]?.title ?? leafName(dottedName))

const namesForAst = (ast: Ast.PublicodeAST): Map<string, DisambiguatedName> => {
	let cached = astNamesCache.get(ast)
	if (cached === undefined) {
		cached = disambiguateNames(Object.keys(ast), (address) =>
			rawTitleOf(ast, address),
		)
		astNamesCache.set(ast, cached)
	}
	return cached
}

/**
 * The author's title when they wrote one, otherwise the last segment of the
 * address, disambiguated across the model with the closest differing parent
 * title (`Parent › Name`). Prefixes whose rule is already in `scope` are omitted.
 */
export const displayName = (
	ast: Ast.PublicodeAST,
	dottedName: string,
	scope?: readonly string[],
): string => {
	const entry = namesForAst(ast).get(dottedName)
	return entry ? formatDisambiguated(entry, scope) : rawTitleOf(ast, dottedName)
}
