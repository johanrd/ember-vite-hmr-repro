# ember-vite-hmr full page reload repro

Minimal reproduction: with [`ember-vite-hmr`](https://github.com/patricklx/ember-vite-hmr)
installed, editing a component triggers a **full page reload** instead of HMR.

Stack: `ember-source@7`, Vite 8, `@embroider/vite@1.7`, `ember-vite-hmr@2.1.5`.

## Reproduce

```bash
pnpm install
pnpm start
```

Open the app, then edit `app/components/my-counter.gts` (e.g. change the button
text) and save. Watch the dev-server output:

```
[vite] page reload .../app/-embroider-entrypoint.js
```

The whole page reloads (the counter resets) instead of hot-updating.

## Expected

A `[vite] hmr update …` that swaps the component in place and preserves the
counter's state.

## Cause

`ember-vite-hmr` injects the HMR boundary into the app entry only when the entry
is named `app/app.js`. This is a TypeScript app, so the entry is **`app/app.ts`**
— the check never matches, the boundary is never wired, and every change falls
back to a full page reload.

The same happens in JavaScript apps whose on-disk folder differs from the package
`name` (e.g. monorepos).

## Fix

https://github.com/patricklx/ember-vite-hmr/pull/464
