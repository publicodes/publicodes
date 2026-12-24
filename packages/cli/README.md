# `@publicodes/cli`

The publicodes [`compiler`](../compiler/) as an NPM package. It exposes the
`publicodes` command, which runs the native compiler for the current platform.

## Install and use

```sh
# npm
npm install --save-dev @publicodes/cli
npx publicodes --help
npx publicodes version

# pnpm
pnpm add --save-dev @publicodes/cli
pnpm exec publicodes --help

# Yarn
yarn add --dev @publicodes/cli
yarn publicodes --help

# Global install
npm install --global @publicodes/cli
publicodes --help
```
