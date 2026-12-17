# AGENTS.md

Brief for coding agents working on this repository.
This file is the single source for project rules. Tool-specific files
(e.g. CLAUDE.md) are thin adapters that point here; never duplicate rules.
If this file conflicts with the repository owner's latest explicit
instruction, the owner's instruction wins; update this file afterwards.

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
- Preserve the `window.fileConverter` API (`describe`, `formats`, `targets`, `convert`, `getLanguage`, `setLanguage`) and the standard `input#pick` file picker; agents depend on them. Do not call `convert()` while the UI is converting.
- When user-visible English text changes, update the Traditional Chinese dictionary in `index.html` to match. Judge translations on the loaded page, not the pre-load static text: the page rewrites some strings after load (e.g. the file-types button), so a string that looks untranslated in source may already be handled.
- `llms.txt` and the API solve correct use once an AI finds the site; they do not solve discovery. Do not claim AI-friendliness from these files alone.

## Approval and credentials (red lines)

- Before any push, deployment, or external publishing, show the repository owner the exact diff/content and wait for explicit approval. Local edits and verification need no approval. This rule is a process gate, not something a file can enforce; do not treat silence as approval.
- Push credentials are least-privilege (this repo only, Contents read/write) with an expiry date; never commit, print, or hardcode a credential. If the credential has expired, stop and ask the owner to approve a new one instead of working around it.
- Execution and review are separate: whoever makes a change does not declare it passed.
- `scripts/check-agent-files.sh` (run in CI) guards the mechanical parts: adapter files stay thin, this file stays short, and no credential-like strings enter the instruction files. It cannot enforce approval; that remains the owner's call.

## Verification (definition of done)

- After changing the site, verify the live GitHub Pages URL, not just the local files; compare local vs live (e.g. file hash) after a push.
- Check layout at 390px width in both English and Traditional Chinese before calling UI work done.
- Report only what was actually checked; mark anything unverified as unverified, with a source link where relevant.
