# ember-vite-hmr — HMR runtime leaks into production builds

With [`ember-vite-hmr`](https://github.com/patricklx/ember-vite-hmr) installed, the
HMR runtime (two instance-initializers and the `vite-hot-reload` service) is **not
gated by mode** and ships into the production bundle, where it monkey-patches
Glimmer's component manager, `Route.setupController`, the resolver, `console.warn`,
and the router microlib.

Stack: `ember-source@7`, Vite 8, `@embroider/vite@1.7`, `ember-vite-hmr@2.1.5`.

## Reproduce

```bash
pnpm install
pnpm build
grep -rE "unrecoverable error occur during render|--hot-version--" dist/assets
```

The grep matches `dist/assets/main-*.js`:

- `unrecoverable error occur during render` — the HMR `console.warn` override
- `--hot-version--` — the router `getRoute` patch from the `vite-hot-reload` service

i.e. HMR-only runtime is in the production bundle. (It never runs in prod, but it
should not ship at all.)

## Expected

No HMR runtime in the production bundle — the grep returns nothing.

## Fix

https://github.com/johanrd/ember-vite-hmr/pull/2
