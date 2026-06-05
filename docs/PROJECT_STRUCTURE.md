# Project Structure

本專案的資料夾架構說明如下：

```
agent_workspace/
├── docs/                   # [資料夾] 專案文件與開發軌跡區
│   ├── legacy_reference/ # 從舊版 Agent_Workspace 備份的參考文件 (包含 BOOTSTRAP, USER 等)
│   └── manual/           # 所有學生講義、安裝指南、教師手冊與 PDF
├── roles/         # AI 團隊（三節點架構）的 Prompt 人格與邊界設定檔
│   ├── OpenClaw.md       # 大腦：負責統籌、拆解任務與驗收
│   ├── AgyDesktop.md     # 主力：負責撰寫前端碼、GUI與文件產出
│   └── AgyCLI.md         # 後端：負責自動化腳本、測試與終端機作業
├── infra/         # 基礎設施與自動化腳本目錄 (包含 run_agy.sh, start_hub.sh 等)
├── config/        # 專案設定檔與環境變數範本 (.env.example 等)
├── workspace/     # AI 執行任務時的實體工作區域
│   ├── inbox/     # 任務看板與任務列隊 (TASK.md)
│   ├── outbox/    # 完成的交付物存放區
│   └── projects/  # 長期疊加開發專案區 (current/)
└── AGENTS.md      # 給 AI 閱讀的最高指導原則
```
