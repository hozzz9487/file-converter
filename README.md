# File Converter 萬用檔案轉換器

Live site 線上網站：https://hozzz9487.github.io/file-converter/

Convert documents, pictures, audio, video, spreadsheets, data, archives, fonts and 3D files between formats — entirely in your browser. Nothing is uploaded, your files never leave your device.

在瀏覽器中轉換文件、圖片、音訊、影片、試算表、資料、壓縮檔、字型與 3D 檔案格式，完全在本機執行，不會上傳任何檔案。

## How to use 使用方式

1. Open the site above. 打開上方網站。
2. Choose files, or drop them anywhere on the page. 選擇檔案，或把檔案拖放到頁面任何位置。
3. Preview your file in each target format first, then save the one you want. 先預覽每種格式的轉換結果，再儲存想要的那一個。
4. Try an example under “Try an example / 試試範例” to see it work without uploading a file. 也可以點「試試範例」直接體驗，不用上傳檔案。

The interface is available in English and Traditional Chinese — use the language button at the top of the sidebar. 介面支援英文與繁體中文，點側欄上方的語言按鈕切換。

## Features 功能

- Preview each target format before saving. 儲存前先預覽每種格式。
- Two-step conversion through a common format when no direct converter exists (for example HEIC → PNG → PDF). 沒有直接轉換器時，會透過共通格式兩步轉換。
- Batch conversion, with several results saved together in a zip. 批次轉換，多個結果會一起存成 zip。
- Works offline after the converters load, except for web fonts. 轉換器載入後即可離線使用（網頁字型除外）。
- Script API for developers and AI agents: `window.fileConverter` (`describe`, `formats`, `targets`, `convert`, `setLanguage`). 提供給開發者與 AI 代理的 `window.fileConverter` 腳本 API。

## Privacy 隱私

No server, no uploads, no accounts. Conversion runs in your browser using WebAssembly engines downloaded into the tab. 沒有伺服器、不上傳、不用帳號，轉換使用下載到分頁內的 WebAssembly 引擎在本機執行。

## Project structure 專案結構

Static site, no build step. 純靜態網站，無需建置。

- `index.html`, `app.js`, `core.js`, `ui.js`, `worker.js` — site shell, conversion logic and interface.
- `a/` — assets: WebAssembly engines, fonts and data files the converters need.
- `e/` — engine modules, one per format family (`pdf.js`, `office.js`, `ffmpeg.js`, …).
- `s/` — sample files for “Try an example / 試試範例”.
- `thumb.jpg` — share preview image. `favicon.png` — site icon, generated from `thumb.jpg`.
- `llms.txt` — machine-readable summary for AI agents. `notices.txt` — third-party licences, please keep it.

## Deploy to GitHub Pages 部署到 GitHub Pages

Already deployed. 已部署完成。

1. Push everything in this folder to the repo root (branch `main`). 把此資料夾所有內容推到儲存庫根目錄（`main` 分支）。
2. Settings → Pages → Source: **Deploy from a branch** → `main` / `(root)` → Save.
3. Wait about a minute, then open https://hozzz9487.github.io/file-converter/. 等約一分鐘即可開啟。

Repository 儲存庫：https://github.com/hozzz9487/file-converter
