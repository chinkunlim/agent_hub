# AI Prompts Reference (提示詞參考手冊)

本文件將專案教學中所使用的各項「AI 提示詞（Prompts）」進行系統化彙整，提供給開發者與進階使用者一個標準化的查詢參考。內容涵蓋了定義 AI 行為邊界的「系統提示詞」，以及驅動小隊運作的「使用者提示詞」，並已將寫死的範例參數化，方便未來作為模板使用。

---

## 1. 核心系統提示詞 (System Prompts)

系統提示詞定義了 AI Agent 的核心性格、行為邊界與協作模式。專案中的具體人格設定位於 `roles/` 目錄下。

### 1.1 領隊 (Leader) 核心設定
- **關聯檔案**：`roles/領隊-洄瀾.md`
- **核心職責**：理解需求 → 任務拆解 → 寫任務紙條 → 檢查成品 → 回報。
- **行為邊界 (Constraints)**：
  - **必須**在派工時寫清楚：做什麼、要什麼格式、什麼時候要。
  - **嚴禁**自己動手做粗活（需交由隊員執行）。
  - **嚴禁**在「手動接力」模式下主動呼叫隊員，必須將交接棒交還給使用者（小隊長）。

### 1.2 隊員 (Member) 核心設定
- **關聯檔案**：`roles/隊員-太魯閣.md`
- **核心職責**：讀取紙條 → 查資料/寫程式/產出初稿 → 留下交接訊息。
- **行為邊界 (Constraints)**：
  - **必須**監聽 `workspace/inbox/` 並將產出放入 `workspace/outbox/`，且**一定留一行交接說明**。
  - **嚴禁**搶在領隊之前決定方向。
  - **嚴禁**在「手動接力」模式下主動回頭叫領隊，必須交棒給使用者。

---

## 2. 環境建置與初始化 (Environment Setup)

### 2.1 專案自動化安裝 (Prompt 0)
- **目標 Agent**：領隊 (Codex)
- **變數說明 (Variables)**:
  - `{{REPO_URL}}`: 預設為 `https://github.com/cwstedctw/ai-agent-team-course`
- **預期行為 (Expected Behavior)**:
  - AI 將檢查本地 Git 環境，根據有無 Git 決定使用 clone 或下載 ZIP。並在桌面建立專案資料夾後，引導使用者重新開啟專案。
- **使用的技巧 (Techniques Used)**:
  - **條件分支 (Conditional Logic)**：明確規範「若有...則...若無...則...」，防止 AI 隨意預設環境。
- **提示詞模板**：
```text
請幫我把這門課的「AI 雙人小隊」設定好。一步一步做，每跑一個指令前先用白話說你要做什麼；
看到要我「允許執行指令」的提示，我確認是 GitHub 或我的桌面後會按允許：
1. 先偵測我的「桌面」實際路徑並印出來（Windows 用 PowerShell [Environment]::GetFolderPath('Desktop')、
   Mac 用 ~/Desktop；注意 Windows 可能是 OneDrive 底下的桌面）。
2. 檢查我這台有沒有 git：
   - 有 git → 在桌面執行 git clone {{REPO_URL}}.git
   - 沒有 git → 不要叫我裝，改用下載 ZIP：抓 {{REPO_URL}}/archive/refs/heads/master.zip 解壓到桌面。
3. 把下載到的資料夾裡的「範本團隊」整包複製到桌面，改名為「我的小隊」。
   若桌面已經有「我的小隊」，先停下來問我：要覆蓋、還是改名成「我的小隊-2」。
4. 把「我的小隊」的完整路徑印出來給我（兩個 app 等一下都要開這個資料夾）。
做完用白話告訴我下一步：關掉你、再打開、Select a project 選「我的小隊」。需要我登入或決定時停下來問我。全程繁體中文台灣用語。
```

### 2.2 領隊報到與環境確認 (Prompt 1)
- **目標 Agent**：領隊 (Codex)
- **預期行為**：AI 將讀取根目錄配置檔，確認並列印當前專案的絕對路徑，並確保具備 `workspace/` 底下資料夾的讀寫權限。
- **提示詞模板**：
```text
你是領隊。請先讀這個資料夾的 AGENTS.md，跟我（小隊長）報到一句，
把這個專案資料夾的完整路徑印出來給我（等一下隊員要開同一個資料夾），
並確認你能讀寫 workspace/inbox、outbox、shared 三個格子。
遇到要我登入帳號或做決定時，停下來告訴我。全程繁體中文台灣用語。
```

---

## 3. 角色設定與訪談 (Role Configuration)

### 3.1 團隊人格動態生成 (Prompt 2)
- **目標 Agent**：領隊 (Codex)
- **變數說明 (Variables)**:
  - `{{DEFAULT_LEADER_NAME}}`: 預設為 洄瀾
  - `{{DEFAULT_MEMBER_NAME}}`: 預設為 太魯閣
- **預期行為**：AI 會開始逐題發問，等待使用者回答後，自動更新 `roles/` 目錄下的 Markdown 檔案內容。
- **使用的技巧 (Techniques Used)**:
  - **反向提示 (Reverse Prompting)**：要求 AI 擔任提問者，而非直接給予指令，引導無經驗使用者完成設定。
- **提示詞模板**：
```text
我想設計一個我自己的 AI 雙人小隊。請你「一題一題問我」，問完幫我把設定寫進這個專案資料夾的
AGENTS.md、領隊人格檔（roles/領隊-{{DEFAULT_LEADER_NAME}}.md）、隊員人格檔（roles/隊員-{{DEFAULT_MEMBER_NAME}}.md）——改名字時只改檔案內容、
保留原檔名不變，免得資料夾長出一堆多餘的人格檔：
1. 領隊要叫什麼名字、什麼個性？
2. 隊員要叫什麼名字、什麼個性？
3. 我最想用這個小隊做什麼（例如排旅遊行程、做報告、整理筆記）？
規則：跑在 codex 上的是領隊、跑在 agy 上的是隊員；兩人靠 workspace 底下的 inbox、outbox、shared
傳紙條；預設「手動接力」模式（可切「全自動」）；全程繁體中文、自然的台灣口語。
我若答「都好」，就用預設：領隊{{DEFAULT_LEADER_NAME}}、隊員{{DEFAULT_MEMBER_NAME}}。先問我第一題。
```

---

## 4. 任務分派與協作流程 (Task Delegation & Workflow)

### 4.1 模式宣告與首件派工 (Prompt 5)
- **目標 Agent**：領隊 (Codex)
- **變數說明 (Variables)**:
  - `{{WORKFLOW_MODE}}`: 可選 `手動接力` 或 `全自動`。
  - `{{TASK_DESCRIPTION}}`: 任務的具體內容與規格要求（例如：花蓮一日遊景點清單...）。
- **預期行為**：領隊會在 `workspace/inbox/` 建立一個實體 Markdown 檔案描述任務，並在對話框中請使用者去通知隊員。
- **使用的技巧 (Techniques Used)**:
  - **角色邊界宣告 (Boundary Setting)**：明確指示「不要自己叫隊員」，強制中斷 AI 迴圈，實現 Human-in-the-loop。
- **提示詞模板**：
```text
這次用「{{WORKFLOW_MODE}}」模式（你拆好任務寫進 workspace/inbox 後就停下來，叫我去請隊員開工，
不要自己叫隊員）。任務：{{TASK_DESCRIPTION}}。
請先把任務拆好寫進 workspace/inbox，再告訴我下一步去叫誰。全程繁體中文。
```

### 4.2 喚醒隊員執行任務 (Prompt 6)
- **目標 Agent**：隊員 (Antigravity)
- **預期行為**：隊員會去讀取 `workspace/inbox/` 內的檔案，產生對應的程式碼或文件並寫入 `workspace/outbox/`，最後留下一段交接文字。
- **提示詞模板**：
```text
你是隊員。請看 workspace/inbox 有沒有領隊派的任務；有的話照著做，
做完把成品放 workspace/outbox 並留一行交接，然後叫我回去請領隊檢查。先回我一句你準備好了。
```

### 4.3 喚醒領隊進行驗收 (Prompt 7)
- **目標 Agent**：領隊 (Codex)
- **預期行為**：領隊會讀取 `outbox` 內的產出物，給出評價，並視需要修改檔案或提出改進建議。
- **提示詞模板**：
```text
隊員已經把成品放在 workspace/outbox 了。請你（領隊）打開來檢查：
有沒有照需求做、哪裡可以更好，需要的話幫我潤飾，最後用三句話跟我總結。繁體中文。
```

### 4.4 Computer Use 自動化手動接力 (Prompt 9)
- **目標 Agent**：支援 GUI 操作的領隊 (Codex)
- **變數說明 (Variables)**:
  - `{{TASK_TOPIC}}`: 任務主題。
  - `{{OUTPUT_FORMAT}}`: 期待的輸出格式或欄位要求。
  - `{{EXPECTED_FILES}}`: 預期輸出的檔案清單。
- **預期行為**：領隊會開始控制滑鼠鍵盤，自動切換至隊員的視窗並貼上指令，等待完成後自動進行審查。
- **使用的技巧 (Techniques Used)**:
  - **思維鏈 (Chain of Thought, CoT)**：將複雜的操作拆解為明確的 Step 1 到 5。
  - **少樣本/格式約束 (Format Prompting)**：嚴格定義最後交付的格式，避免 AI 產生發散的結果。
- **提示詞模板**：
```text
請用 Computer Use 幫我操作 Antigravity（隊員）視窗，完成一次手動接力流程。

分工：
- 你（領隊 Codex）：拆任務、寫派工紙條、最後檢查。
- 隊員 Antigravity：讀取派工紙條、完成成品、寫入 outbox。

任務主題：{{TASK_TOPIC}}

流程：
1. 你先把任務拆好，寫入 workspace/inbox/task.md。
2. 你再用 Computer Use 操作 Antigravity 視窗，把以下指令貼進去並送出：
   「請讀取 workspace/inbox/task.md，照任務完成成品，放進 workspace/outbox/，並留下 workspace/outbox/handoff.md 交接說明。完成後請停下來，只回報『已完成，可請領隊檢查』。」
3. 等 Antigravity 完成後，你讀取 workspace/outbox 的成品與 handoff.md。
4. 你檢查成品是否符合 workspace/inbox/task.md 的規格。
5. 你最後把審查結果回報給我。

交付格式：{{OUTPUT_FORMAT}}

輸出檔案：
{{EXPECTED_FILES}}
```

---

## 5. 錯誤排除 (Troubleshooting)

### 5.1 路徑不同步診斷 (Prompt 8)
- **目標 Agent**：任何發生同步異常的 Agent
- **預期行為**：印出完整的路徑樹狀結構，並指導無經驗使用者如何進行基礎的目錄核對。
- **提示詞模板**：
```text
我想讓兩個 AI 用同一個專案資料夾協作，但隊員看不到領隊放的檔案。
請幫我診斷：把你現在的專案資料夾完整路徑印出來，
再告訴我怎麼確認另一邊是不是同一個資料夾、以及怎麼對齊。繁體中文、一步一步、像對長輩說話。
```
