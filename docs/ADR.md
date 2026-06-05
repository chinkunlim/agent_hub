# Architecture Decision Records (ADR)

記錄專案重大的架構決策與變更歷史。

## ADR 001: 轉型為 Agent Workspace 架構
- **Date**: 2026-06-05
- **Status**: Accepted
- **Context**: 原始的通識課程教材包（`agents-hub`）將講義、範本混合放在根目錄，容易與實際運作的 Agent Workspace 混淆。
- **Decision**: 參考前一版 `agent_workspace` 結構，將講義文件獨立至 `docs/`，將 AI 角色獨立至 `roles/`，將指令腳本歸入 `infra/`，並讓 `workspace/` 回歸專案根目錄。
- **Consequences**: 學生或開發者會得到一個更專業、更符合業界規範的 Agent 開發資料夾架構。

## ADR 002: 轉型為三節點專業工作流
- **Date**: 2026-06-05
- **Status**: Accepted
- **Context**: 專案原先為服務無程式基礎的大學生，使用「OpenAI Codex (領隊) + Antigravity (隊員)」的雙人小隊設計。隨著專案需求提升，需要處理背景自動化腳本與本地高隱私推論。
- **Decision**: 全面引入「OpenClaw (總樞紐/領隊)」、「Antigravity Desktop (前端)」、「Antigravity CLI (後端)」三節點架構，並搭配本地開源模型「Ollama」。所有 Markdown 文件（包含 README.md 與 AGENTS.md）全面更新以反映此架構。
- **Consequences**: 專案正式從通識教育教材，升級為具備高度分工與本地算力整合的專業級 Multi-Agent 自動化工作區。

## ADR 003: 引入看板任務佇列與疊加開發機制
- **Date**: 2026-06-05
- **Status**: Accepted
- **Context**: 舊版架構中，AgyCLI 每次處理任務都會覆寫檔案，且缺乏任務進度追蹤，導致無法開發複雜專案。
- **Decision**: 在 `workspace/inbox/TASK.md` 建立看板打勾機制，並強制將 AgyCLI 的工作目錄設定為 `workspace/projects/current/` 以實現檔案的逐步更新而非覆寫。
- **Consequences**: 代理團隊具備了接續開發長期專案與記憶任務進度的能力。

## ADR 004: 使用底層 pkill 實作 Terminal 優雅關閉
- **Date**: 2026-06-05
- **Status**: Accepted
- **Context**: 當呼叫 `stop_agy.sh` 時，AppleScript 直接關閉 Terminal 會因為 CLI 程序正在運行而彈出警告視窗卡住，若模擬按鍵又容易受視窗焦點影響而失敗。
- **Decision**: 放棄 AppleScript 模擬 `Ctrl+D` 或 `Ctrl+C` 的作法，改為先使用 Bash `do shell script "pkill -f 'agy cli'"` 強制拔管終止程序，再關閉視窗。
- **Consequences**: 實現 100% 無痛、無干擾的遠端下班關機機制。

## ADR 005: 引入交接檔與一鍵啟動輔助腳本
- **Date**: 2026-06-05
- **Status**: Accepted
- **Context**: 對話重啟時 AI 容易喪失前次工作脈絡；且重啟電腦後需手動開啟多個背景服務，較為繁瑣。舊版專案已有解決方案。
- **Decision**: 從舊版專案移植 `workspace/shared/HANDOFF.md` 機制，整合至 AgyDesktop 的對話生命週期協定中；並建立 `infra/start_hub.sh` 一鍵啟動 Ollama 與 OpenClaw Gateway。
- **Consequences**: 大幅降低人為維護成本，實現無縫接軌的跨對話開發體驗。
