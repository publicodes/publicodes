export type Page<Metadata> = {
	slug: string;
	path: string;
	metadata: Metadata & {
		headings: Array<{ title: string; level: number; slug: string }>;
		description: string;
	};
};

export function getMarkdownPagesInfo<Metadata>(
	globImport: Record<string, () => Promise<unknown>>
): Promise<Array<Page<Metadata>>> {
	return Promise.all(
		Object.entries(globImport).map(async ([path, page]) => {
			const pageContent = (await page()) as {
				metadata: Page<Metadata>['metadata'];
			};
			const metadata = pageContent.metadata;

			metadata.headings = metadata.headings.filter(
				({ level }) => level >= 2 && level <= 3
			);
			path = path
				.replace(/^.*\/routes/, '')
				.replace('/+page.svelte.md', '')
				.replace(/\(.*?\)\//g, '');
			return {
				slug: path.split('/').pop() as string,
				path: path.concat('/'),
				metadata
			};
		})
	);
}
