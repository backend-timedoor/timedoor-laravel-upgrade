# Frontend upgrade guidance

Apply only when the guide or target skeleton requires frontend changes, or the user asked. Never infer a frontend migration from a backend upgrade alone.

- Inspect `package.json`, the lockfile (this picks the package manager: `package-lock.json` → npm, `pnpm-lock.yaml` → pnpm, `yarn.lock` → yarn), `webpack.mix.js`, `vite.config.*`, `resources/js`, `resources/css`.
- Pick stack by what the project uses, not by N: `webpack.mix.js` → Mix, `vite.config.*` → Vite. Laravel 6–8 skeletons ship Mix; Vite needs Laravel 9.19.0+. For N < 9, stay on Mix: never migrate to Vite. Only bump `laravel-mix` when the guide or a build failure requires it.
- Mix → Vite: allowed only for N ≥ 9 with framework ≥ 9.19.0, and only when the user asked (the guide does not require it). Follow official Laravel Vite docs for N. Steps, in order:
  1. Remove `laravel-mix`; install `vite` and `laravel-vite-plugin` (plus `@vitejs/plugin-vue` / `@vitejs/plugin-react` if the project uses Vue/React).
  2. Create `vite.config.js` with entry points taken from `webpack.mix.js` (e.g. `resources/js/app.js`).
  3. Scripts in `package.json`: `dev` → `vite`, `build` → `vite build`.
  4. `require()` → ES `import` in the entry files only.
  5. `MIX_*` env vars → `VITE_*`; `process.env.MIX_*` → `import.meta.env.VITE_*`. Edit `.env.example` too; list `.env` changes under "Needs manual review", never edit `.env`.
  6. Blade: `mix('path')` → `@vite(['path'])`.
  7. Delete `webpack.mix.js` and Mix-only config/copy tasks last, after the build gate passes. Copy tasks with no Vite equivalent → "Needs manual review".
  Never rewrite project JS/CSS, components, or views beyond these steps. Keep project customizations. Same rules apply to Vite major bumps.
- Run frontend commands in the same runtime as PHP (Docker service when Docker indicators exist, else host). Check `node -v` against the Node requirement of the target toolchain; if too old, halt and tell the user. Never install or switch Node.
- Migration needing a choice (Mix vs Vite, framework preset) or changing UI behavior: record under "Needs manual review", do not edit.
- Never commit build output (`public/build`, `public/js`, `public/css`) unless the project already tracks it.
