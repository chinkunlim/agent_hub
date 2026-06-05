# 專案開發規範 (Guidelines)

為確保專案的一致性、可讀性與高品質，未來**所有的修改與開發，都必須嚴格遵守以下規範**。

## 1. 📂 目錄與架構管理
目前的標準資料夾架構如下，請依照分類放置檔案，**嚴禁將檔案隨意堆疊在根目錄**：
- `src/`：所有的應用程式原始碼、核心業務邏輯。
- `tests/`：單元測試與整合測試。
- `config/`：設定檔與環境變數範本。
- `docs/`：專案文件（包含 `CHANGELOG.md`, `ROADMAP.md`, `ADR.md` 以及 AI 人格設定檔）。
- `workspace/`：專屬 AI 團隊的自動化通訊與任務交接區 (`inbox`, `outbox`, `broadcast`, `shared`)。

## 2. 💻 程式碼撰寫風格 (Coding Style)
- **命名規範**：
  - 變數與函式：使用 `camelCase` (例如 `getUserData`)。
  - 檔案與資料夾名稱：一律使用小寫及連接線 `kebab-case` (例如 `user-profile.js`)。
- **DRY 原則 (Don't Repeat Yourself)**：避免重複程式碼，共用的邏輯必須抽出成為獨立函式或模組。
- **單一職責原則 (Single Responsibility)**：一個函式或檔案只負責做好一件事情。

## 3. 🤖 AI 團隊協作與守則
- **權責分明**：
  - 領隊 (Claw) 只負責對外溝通與撰寫任務企劃 (`inbox`)，不直接改扣。
  - 隊員 (Gravity) 負責看 `inbox` 實作程式碼，產出放 `outbox` 並透過 `broadcast` 回報，不亂猜模糊需求。
- **同步更新紀錄**：
  - 只要有新增功能或重大變更，執行者（Gravity）**必須**同步更新 `docs/CHANGELOG.md`。
  - 若涉及架構改變，必須在 `docs/ADR.md` 留下決策紀錄。

## 4. 🚀 版本控管與 Git 流程
- 遵守 `docs/VERSION_CONTROL.md` 定義的分支與發布流程。
- Commit Message 必須清晰說明變更動機（例如：`feat: 增加使用者登入功能` 或 `fix: 修復購物車金額計算錯誤`）。
