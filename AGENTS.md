# AGENTS.md

Brief for coding agents working on this repository.

## What this is

File Converter （萬用檔案轉換器）: a static, browser-only file converter. No build step, no server, files are never uploaded. Deployed to GitHub Pages from `main` / (root) at https://hozzz9487.github.io/file-converter/.

## Layout

- `index.html` — page shell, i18n layer (English source text → Traditional Chinese), `window.fileConverter` API, agent guide.
- `app.js`, `core.js`, `ui.js`, `worker.js` — conversion logic and interface (minified bundles; treat as generated, edit with care).
- `a/` — assets: WebAssembly engines, fonts, data. `e/` — engine modules, one per format family. `s/` — sample files.
- `llms.txt`, `index.md`, `.well-known/agent.json`, `robots.txt`, `sitemap.xml` — discovery files for crawlers and AI agents. Keep them accurate; never advertise an endpoint that does not exist.
- `README.md` (English) and `README.zh-TW.md` (Traditional Chinese) — keep structure aligned; update both together.
- `notices.txt` — third-party licences. Keep it. `build-scripts.txt` — how the WASM engines are rebuilt.

## Rules

- Keep everything static and self-contained; do not add a server, uploads, accounts or tracking.
- Preserve the `window.fileConverter` API (`describe`, `formats`, `targets`, `convert`, `getLanguage`, `setLanguage`) and the standard `input#pick` file picker; agents depend on them.
- When user-visible English text changes, update the Traditional Chinese dictionary in `index.html` to match.
- After changing the site, verify the live GitHub Pages URL, not just the local files.
