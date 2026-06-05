#!/bin/bash

# 這個腳本由 OpenClaw 觸發，負責建立任務檔案、彈出 Terminal 視窗並啟動 AgyCLI
WORKSPACE_DIR=$(pwd)

# 取得第一個參數作為任務內容
TASK_CONTENT="$1"

# 如果有傳入任務內容，就寫入看板紀錄
if [ -n "$TASK_CONTENT" ]; then
    mkdir -p "$WORKSPACE_DIR/workspace/inbox"
    mkdir -p "$WORKSPACE_DIR/workspace/projects/current"
    
    # 寫入歷史追蹤紀錄（看板）
    TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
    echo "- [ ] [AgyCLI] [${TIMESTAMP}] $TASK_CONTENT" >> "$WORKSPACE_DIR/workspace/inbox/TASK.md"
fi

# 使用 AppleScript 尋找是否已經有開啟的 AgyCLI 視窗
osascript <<EOF
tell application "Terminal"
    set targetTab to missing value
    repeat with w in windows
        repeat with t in tabs of w
            if "agy" is in (processes of t) then
                set targetTab to t
                set frontmost of w to true
                set selected of t to true
                exit repeat
            end if
        end repeat
        if targetTab is not missing value then exit repeat
    end repeat

    activate

    if targetTab is missing value then
        set newTab to do script "cd '$WORKSPACE_DIR' && agy cli --dangerously-skip-permissions"
        delay 3
        do script "請開啟 workspace/inbox/TASK.md，尋找最下方標示為 [ ] 且指派給 [AgyCLI] 的未完成任務進行執行。你必須在 workspace/projects/current/ 資料夾內進行開發與修改。任務完成後，請務必將 TASK.md 中該任務的 [ ] 修改為 [x] 以標示完成。" in newTab
    else
        do script "請開啟 workspace/inbox/TASK.md，尋找最下方標示為 [ ] 且指派給 [AgyCLI] 的未完成任務進行執行。你必須在 workspace/projects/current/ 資料夾內進行開發與修改。任務完成後，請務必將 TASK.md 中該任務的 [ ] 修改為 [x] 以標示完成。" in targetTab
    end if
end tell
EOF
