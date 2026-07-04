# Zeabur 部署修正紀錄 v1.11.5

## 本版修正重點

### 1. 修正 `.npmrc not found` 導致 Docker build 失敗
Zeabur 使用 ZIP / 上傳部署時，Docker build context 可能未包含 `.npmrc` 這類 dotfile。
上一版 Dockerfile 使用：

```dockerfile
COPY package.json package-lock.json .npmrc ./
```

因此在 Zeabur 端發生：

```text
"/.npmrc": not found
```

本版已改為：

```dockerfile
COPY package.json package-lock.json ./
RUN npm config set registry https://registry.npmjs.org/ \
    && npm ci --omit=dev --no-audit --no-fund
```

也就是不再依賴 `.npmrc` 檔案，直接在 Dockerfile 內設定 npm registry。

### 2. 保留 runtime dependency 修正
- `dotenv` 已列於 production dependencies。
- `server.js` 對 `dotenv` 採容錯載入，Zeabur runtime 不會因 dotenv 載入問題直接崩潰。

### 3. 封包清理確認
已確認封包內沒有：
- `node_modules`
- `.env` / `.env.*`
- 舊版 ZIP
- `__MACOSX`
- 舊版 1P / 1p 資料夾
- 重複 `server.js`
- 重複 `public/app.js`
- 重複「裁罰試算系統」按鈕

### 4. 保留功能
- 首頁右上方「裁罰試算系統」一鍵跳轉。
- 連結：https://ly2wntpc.zeabur.app/
- 不新增環境變數。
- Port 維持 8080。
