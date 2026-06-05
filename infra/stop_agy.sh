#!/bin/bash

# 這個腳本由 OpenClaw 觸發，用來關閉正在執行 AgyCLI 的 Terminal 分頁
osascript <<EOF
tell application "Terminal"
    set windowsToClose to {}
    repeat with w in windows
        repeat with t in tabs of w
            if "agy" is in (processes of t) then
                set end of windowsToClose to w
                exit repeat
            end if
        end repeat
    end repeat
    
    if (count of windowsToClose) > 0 then
        -- 1. Kill the process to prevent the "Processes are running" warning dialog
        try
            do shell script "pkill -f 'agy cli'"
        end try
        
        delay 1
        
        -- 2. Close the window(s)
        repeat with w in windowsToClose
            try
                close w
            end try
        end repeat
    end if
end tell
EOF

echo "Successfully closed AgyCLI tab(s)"
