# Node Topic

Node.js, npm, yarn, pnpm, and bun helper functions and aliases for streamlining JavaScript/TypeScript development workflows.

## Functions

### `npmfresh()`
Removes `node_modules` and `package-lock.json`, then runs a fresh `npm install`.

**Usage:**
```bash
npmfresh
```

### `yarnfresh()`
Removes `node_modules` and `yarn.lock`, then runs a fresh `yarn install`.

**Usage:**
```bash
yarnfresh
```

## Aliases

### npm Shortcuts
- `ni` - `npm install`
- `nid` - `npm install --save-dev`
- `nr` - `npm run`
- `nrd` - `npm run dev`
- `nrb` - `npm run build`
- `nrs` - `npm run start`
- `nrt` - `npm run test`
- `nu` - `npm update`
- `nci` - `npm ci` (clean install from lockfile)

### yarn Shortcuts
- `yi` - `yarn install`
- `ya` - `yarn add`
- `yad` - `yarn add --dev`
- `yr` - `yarn run`
- `yrd` - `yarn dev`
- `yrb` - `yarn build`
- `yrs` - `yarn start`
- `yrt` - `yarn test`
- `yu` - `yarn upgrade`

### pnpm Shortcuts
- `pi` - `pnpm install`
- `pa` - `pnpm add`
- `pad` - `pnpm add -D`
- `pr` - `pnpm run`
- `prd` - `pnpm dev`
- `prb` - `pnpm build`

### bun Shortcuts
- `bi` - `bun install`
- `ba` - `bun add`
- `bad` - `bun add -d`
- `br` - `bun run`
- `brd` - `bun dev`
- `brb` - `bun build`

## Dependencies

- Node.js must be installed
- Package manager aliases require the respective tool (npm, yarn, pnpm, or bun)
