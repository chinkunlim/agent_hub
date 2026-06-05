# AGENTS.md — 給「多重 Agent 團隊」的最高指導原則

> 你（AI）如果在這個 repo 裡被啟動，或被貼了這個 repo 的連結，請嚴格遵守這份開機指引。
> 目標：**確保整個自動化流程（Telegram ➔ OpenClaw ➔ AgyCLI 彈出視窗 ➔ OpenClaw 回報）能夠穩定運作，並且維護工具（AgyDesktop）不被干擾。**

## 團隊角色與分工

本專案採用高度特化的「Telegram 自動化工作流」，你必須先釐清自己目前的身份：
- **總樞紐・OpenClaw**：唯一的對外窗口。接收 Telegram 訊息，使用 `Gemma:e4b` 分析意圖，建立待辦事項與 Prompts，並**主動啟動 AgyCLI** 交予執行，最後透過 Telegram 回報使用者。
- **執行苦力・AgyCLI**：實體執行者。被 OpenClaw 喚醒後會**直接彈出終端機視窗**執行工作，完成後**必須**通知 OpenClaw。
- **專屬架構師・AgyDesktop**：**[僅限人類開啟]**。不參與日常自動化迴圈，專職用於維護、修改本專案的架構與程式碼。

⚠️ **注意：所有 Agent 的詳細性格、工作流與邊界，皆存放於 `roles/` 資料夾中。請在開工前閱讀符合你身分的 `.md` 檔案！**

## 全自動協作守則 (Execution Loop)

本系統的核心迴圈不允許任何環節出錯：
1. **觸發**：使用者透過 Telegram 發送需求給 OpenClaw（例如：「幫我建立一個簡單的 JS 程式」）。
2. **分析與排程**：OpenClaw 使用 Gemma:e4b 分析後，將任務準備好，並寫入 `workspace/inbox/TASK.md` 任務看板。
3. **主動啟動**：OpenClaw **主動喚醒/啟動** AgyCLI 程式。
4. **疊加執行**：AgyCLI 彈出終端機視窗，在 `workspace/projects/current/` 中開始執行被交付的 Prompts 與任務。
5. **打卡交接**：AgyCLI 執行完畢後，去 `TASK.md` 將任務打勾 `[x]`，保存產出，並主動發出通知告訴 OpenClaw 任務已完成。
6. **回報**：OpenClaw 接到通知，讀取結果，並回傳 Telegram 訊息給使用者。

## 重要環境原則

- **嚴格的檔案管理**：
   - 所有與一般任務相關的程式碼、產出與交流紀錄，必須嚴格限制在 `workspace/` 資料夾內進行。
   - 只有 AgyDesktop（在人類操作下）有權限修改 `docs/`, `roles/`, `infra/`, `config/` 或專案根目錄的結構。
- 專案內部日誌與文件紀錄使用繁體中文，溝通語氣力求自然、不拖泥帶水。
