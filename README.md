# Photo Mark

批次把照片裁成同一尺寸並加上水印的單檔網頁工具。電腦與手機都能用，照片只在你的瀏覽器裡處理，不會上傳。

A single-file web tool that crops photos to one size and adds a watermark. Works on desktop and mobile. Photos are processed in your browser and never uploaded.

## 使用 / Usage

1. 開啟 `photo-mark.html`（或部署到 GitHub Pages 後用網址開啟）。
2. 選擇照片，可一次多張。
3. 設定比例與寬度（預設 3:2、1550px）；需要的話設定檔案大小上限。
4. 加上水印：上傳透明背景 PNG logo，或直接輸入文字。
5. 版面可選「單個」（可在預覽上拖曳）或「滿版平鋪」（斜向重複，降低被盜用的機會）。
6. 按「處理」，再下載 ZIP；手機可用「分享／存到相簿」。

## 功能 / Features

- 比例裁切：3:2、4:3、16:9、1:1、4:5、原比例（置中裁切）
- 輸出寬度、JPEG／WebP、檔案大小上限（自動降低畫質）、不放大小圖
- 水印：圖片 Logo（可轉白／黑）或文字；單個或滿版平鋪；位置、大小、透明度、間距、角度、陰影
- 自動依 EXIF 轉正照片
- 中文／English 介面
- 無需安裝、無外部依賴、無追蹤

## 部署 / Deploy

執行 `./build.sh` 產生 `dist/photo-mark.html`（單一檔案），把它放進 repo（建議命名為 `index.html`，或用 Pages 指向 `dist/`），在 Settings → Pages 選擇分支即可上線。

## 隱私與安全 / Privacy & security

- 沒有任何上傳：程式裡沒有 `fetch`、`XMLHttpRequest`、`WebSocket`，也沒有外部腳本或字型。預設建置沒有任何追蹤碼。
- `dist/photo-mark.html` 內含嚴格的 Content-Security-Policy（`connect-src 'none'`），瀏覽器會直接擋掉所有對外連線。你可以在開發者工具的 Network 分頁自行驗證，或斷網後使用。
- 不使用 Cookie、IndexedDB、Service Worker。唯一存在 `localStorage` 的是介面設定（比例、寬度、水印文字等），不含照片與 Logo。
- 輸出的圖片會重新編碼，原始 EXIF（含 GPS、相機序號）不會被保留；色彩描述檔也不會保留。
- Your photos never leave your device. The CSP in `dist/photo-mark.html` makes the browser block every outgoing connection, so you can verify it yourself.

## 使用次數統計（選用）/ Optional usage counter

預設建置完全沒有統計。若想知道有多少人使用，可用 [GoatCounter](https://www.goatcounter.com/)（免費、無 Cookie、只計次數）：

```
GOATCOUNTER=你的站台代碼 ./build.sh
```

啟用後頁面只會多送出匿名的「瀏覽」「處理完成」「下載 ZIP」計數，CSP 也只會放行該 GoatCounter 網域。檔名、EXIF、照片內容絕不送出。頁面會自動加上說明文字。也可以不加任何程式，直接看 GitHub repo 的 Insights → Traffic。

Without `GOATCOUNTER` the build contains no analytics at all. With it, only anonymous counts (visit, batch processed, ZIP downloaded) are sent, and the CSP allows that single host.

## 建置 / Build

`photo-mark.html` 是原始檔。執行 `./build.sh` 會在 `dist/` 產生：

- `photo-mark.html`：含嚴格 CSP，用於 GitHub Pages 或本機。
- `photo-mark.preview.html`：不含 CSP 標籤，供會自行注入執行環境的託管平台預覽。

## 注意 / Notes

- 本 repo 不內建任何品牌 Logo。請自行上傳你有權使用的 Logo。
- 平鋪水印只能增加移除難度，不能完全防止盜用。
- HEIC 等瀏覽器無法解碼的格式會被略過並提示。
- 超大照片在低記憶體的手機上可能處理失敗，建議分批。

## 授權 / License

MIT，見 [LICENSE](LICENSE)。公開前請把授權人改成你自己的名稱。
