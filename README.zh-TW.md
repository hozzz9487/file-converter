# 萬用檔案轉換器

[English](README.md) | **繁體中文**

![萬用檔案轉換器](screenshot.png)

**線上網站：https://hozzz9487.github.io/file-converter/**

在瀏覽器中轉換文件、圖片、音訊、影片、試算表、資料、壓縮檔、字型與 3D 檔案格式，完全在本機執行，不會上傳任何檔案，檔案不會離開你的裝置。

## 使用方式

1. 打開上方線上網站。
2. 選擇檔案，或把檔案拖放到頁面任何位置。
3. 先預覽每種格式的轉換結果，再儲存想要的那一個。
4. 也可以點「試試範例」直接體驗，不用上傳檔案。

介面支援英文與繁體中文，點側欄上方的語言按鈕切換。

## 功能

- 儲存前先預覽每種格式。
- 沒有直接轉換器時，會透過共通格式兩步轉換（例如 HEIC → PNG → PDF）。
- 批次轉換，多個結果會一起存成 zip。
- 轉換器載入後即可離線使用（網頁字型除外）。
- 提供給開發者與 AI 代理的 `window.fileConverter` 腳本 API（`describe`、`formats`、`targets`、`convert`、`setLanguage`），詳見 [`llms.txt`](llms.txt)。

## 隱私

沒有伺服器、不上傳、不用帳號，轉換使用下載到分頁內的 WebAssembly 引擎在本機執行。

## 專案結構

純靜態網站，無需建置。

- `index.html`、`core.js`、`ui.js`、`worker.js` — 網站外殼、轉換邏輯與介面。
- `a/` — 資源：轉換器需要的 WebAssembly 引擎、字型與資料檔。
- `e/` — 引擎模組，每個格式家族一個（`pdf.js`、`office.js`、`ffmpeg.js` 等）。
- `s/` — 「試試範例」的範例檔案。
- `screenshot.png` — 網站實際截圖。`og.png` — 分享預覽圖。`favicon.png` — 網站圖示。
- `llms.txt` — 給 AI 代理看的機器可讀說明。`notices.txt` — 第三方授權聲明，請保留。

## 架構

```mermaid
flowchart TD
    U["使用者<br/>拖放 / 選檔 / 貼上"] --> IDX["index.html<br/>頁面外殼、中英介面、window.fileConverter API"]
    AI["AI / 程式<br/>window.fileConverter · llms.txt"] --> IDX
    IDX --> UI["ui.js<br/>介面（import core.js）"]
    UI --> CORE["core.js<br/>判斷格式 · 查可轉目標 · 決定引擎<br/>為每個引擎開背景執行緒"]
    CORE --> W["worker.js<br/>接收工作、回報進度、需要時才載入資產"]
    W -->|"import e/引擎.js"| E["e/ — 18 個轉換引擎<br/>文件：office docs pdf sheets pim subs<br/>影像/影音：magick pixels canvas av ffmpeg font<br/>資料：data geo archive · 3D/CAD：model cad ifc"]
    E -->|"需要時才載入"| A["a/ — 12 個資產資料夾<br/>WebAssembly、字型與資料檔"]
    IDX -.-> S["s/ — 11 個範例檔"]
```

全部在瀏覽器裡執行；GitHub Pages 只放靜態檔案。

## 部署到 GitHub Pages

已部署在上方線上網站。若要部署自己的版本：

1. 把此資料夾所有內容推到儲存庫根目錄（`main` 分支）。
2. Settings → Pages → Source: **Deploy from a branch** → `main` / `(root)` → Save。
3. 等約一分鐘，打開 `https://<user>.github.io/<repo>/` 即可。

儲存庫：https://github.com/hozzz9487/file-converter
