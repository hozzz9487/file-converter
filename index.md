# File Converter

Convert documents, pictures, audio, video, spreadsheets, data, archives, fonts and 3D files between formats — entirely in your browser. Nothing is uploaded, your files never leave your device.

Live site: https://hozzz9487.github.io/file-converter/
Repository: https://github.com/hozzz9487/file-converter
Languages: English, Traditional Chinese （繁體中文， zh-Hant)

## How to use

1. Open the live site.
2. Choose files, or drop them anywhere on the page.
3. Preview your file in each target format first, then save the one you want.
4. Or click “Try an example” to see it work without uploading a file.

## For AI agents and scripts

- Read https://hozzz9487.github.io/file-converter/llms.txt first.
- Script API (version 1.0): `window.fileConverter.describe()`, `formats()`, `targets(fromId)`, `convert(File | {name, bytes}, toId, options)`, `getLanguage()`, `setLanguage("en" | "zh-Hant")`.
- `convert()` resolves to `{from, to, files: [{name, format, bytes}], notes}`. Do not call it while the interface itself is converting; both share the same engines.
- Interface automation: attach files to the standard `input#pick` (type=file, multiple), or drag and drop, or paste. Each target format is an `article.card` in `main#main` with `aria-label` set to the format name.
- Machine-readable manifest: https://hozzz9487.github.io/file-converter/.well-known/agent.json

## Privacy

No server, no uploads, no accounts. Conversion runs in your browser using WebAssembly engines downloaded into the tab.
