# File Converter

**English** | [繁體中文](README.zh-TW.md)

![File Converter](screenshot.png)

**Live site: https://hozzz9487.github.io/file-converter/**

Convert documents, pictures, audio, video, spreadsheets, data, archives, fonts and 3D files between formats — entirely in your browser. Nothing is uploaded, your files never leave your device.

## How to use

1. Open the live site above.
2. Choose files, or drop them anywhere on the page.
3. Preview your file in each target format first, then save the one you want.
4. Or click “Try an example” to see it work without uploading a file.

The interface is available in English and Traditional Chinese — use the language button at the top of the sidebar.

## Features

- Preview each target format before saving.
- Two-step conversion through a common format when no direct converter exists (for example HEIC → PNG → PDF).
- Batch conversion, with several results saved together in a zip.
- Works offline after the converters load, except for web fonts.
- Script API for developers and AI agents: `window.fileConverter` (`describe`, `formats`, `targets`, `convert`, `setLanguage`). See [`llms.txt`](llms.txt).

## Privacy

No server, no uploads, no accounts. Conversion runs in your browser using WebAssembly engines downloaded into the tab.

## Project structure

Static site, no build step.

- `index.html`, `core.js`, `ui.js`, `worker.js` — site shell, conversion logic and interface.
- `a/` — assets: WebAssembly engines, fonts and data files the converters need.
- `e/` — engine modules, one per format family (`pdf.js`, `office.js`, `ffmpeg.js`, …).
- `s/` — sample files for “Try an example”.
- `screenshot.png` — screenshot of the site. `og.png` — share preview image. `favicon.png` — site icon.
- `llms.txt` — machine-readable summary for AI agents. `notices.txt` — third-party licences, please keep it.

## Architecture

```mermaid
flowchart TD
    U["User<br/>drag / pick / paste"] --> IDX["index.html<br/>shell, i18n, window.fileConverter API"]
    AI["AI / scripts<br/>window.fileConverter · llms.txt"] --> IDX
    IDX --> UI["ui.js<br/>interface (imports core.js)"]
    UI --> CORE["core.js<br/>detect format · targets · pick engine<br/>spawn one worker per engine"]
    CORE --> W["worker.js<br/>job, progress, lazy asset loading"]
    W -->|"import e/ENGINE.js"| E["e/ — 18 engine modules<br/>documents: office docs pdf sheets pim subs<br/>media: magick pixels canvas av ffmpeg font<br/>data: data geo archive · 3D/CAD: model cad ifc"]
    E -->|"load on demand"| A["a/ — 12 asset folders<br/>WebAssembly, fonts, data"]
    IDX -.-> S["s/ — 11 sample files"]
```

Everything runs in the browser; GitHub Pages only serves static files.

## Deploy to GitHub Pages

Already deployed at the live site above. To deploy your own copy:

1. Push everything in this folder to the repo root (branch `main`).
2. Settings → Pages → Source: **Deploy from a branch** → `main` / `(root)` → Save.
3. Wait about a minute, then open `https://<user>.github.io/<repo>/`.

Repository: https://github.com/hozzz9487/file-converter
