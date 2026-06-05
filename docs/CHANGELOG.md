# Changelog

本專案所有的顯著變動將會記錄在此檔案中。

## [Unreleased]
### Added
- 建立 `docs/`、`roles/`、`infra/`、`config/` 等標準化工作區資料夾結構。
- 新增多份紀錄文件：`ADR.md`, `CHANGELOG.md`, `ROADMAP.md` 等。
- 新增三個專屬的角色設定檔：`領隊-OpenClaw.md`、`隊員-AgyDesktop.md`、`隊員-AgyCLI.md` 以配合最新的軟體架構。
- 新增 `workspace/inbox/TASK.md` 任務看板佇列系統與任務自動打勾機制。
- 新增 `workspace/projects/current/` 專案疊加開發資料夾。
- 新增對話生命週期管理協定 (Startup / End-of-Session) 於 `AgyDesktop.md` 附錄。
- 移植 `workspace/shared/HANDOFF.md` 交接機制，確保跨日對話進度不遺失。
- 新增 `infra/start_hub.sh` 提供基礎服務 (Ollama, OpenClaw) 一鍵啟動。
- 新增 `docs/legacy_reference/` 資料夾，備份舊版 Agent_Workspace 的參考檔案。

### Changed
- 將原本散落在根目錄的課程講義與手冊（如 `01_學生講義.md`）全部移動至 `docs/` 資料夾。
- 將 `build_pdf.py` 移至 `infra/`。
- 攤平 `範本團隊/` 資料夾，角色設定檔移至 `roles/`，工作區移至根目錄的 `workspace/`。
- 更新 `infra/run_agy.sh` 以支援 Task History 與特定專案目錄，並強制使用 `pkill` 進行優雅關機 (`stop_agy.sh`) 避免 Terminal 警告。
- 更新 `SOUL.md`，加入禁止 OpenClaw 直接使用檔案寫入工具的致命鐵律。
