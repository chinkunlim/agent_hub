#!/bin/bash
# 監控 inbox 資料夾，一旦有新任務，自動喚醒 Gravity 處理。

WORKSPACE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INBOX_DIR="$WORKSPACE_DIR/workspace/inbox"
PROCESSED_DIR="$WORKSPACE_DIR/workspace/inbox/processed"

mkdir -p "$PROCESSED_DIR"

echo "=============================================="
echo " 👀 Gravity Watchdog 啟動！自動接單模式 ON"
echo " 正在監控: $INBOX_DIR"
echo "=============================================="

while true; do
    for file in "$INBOX_DIR"/*; do
        if [ -f "$file" ]; then
            filename=$(basename "$file")
            
            # 排除 inbox 用途說明檔和系統隱藏檔
            if [[ "$filename" == "README.md" || "$filename" == .* ]]; then
                continue
            fi

            echo ""
            echo "🚨 [$(date +'%H:%M:%S')] 發現新任務：$filename ！"
            echo "🚀 喚醒 Gravity 進行處理..."
            
            # 將任務丟給 agy (Antigravity CLI)
            cd "$WORKSPACE_DIR" && agy -i "有新任務進來了！請嚴格執行 roles/Gravity.md 的 SOP，讀取 $file 的內容並開始實作。"
            
            # 處理完畢後，把檔案移到 processed 避免重複執行
            mv "$file" "$PROCESSED_DIR/"
            echo "✅ 任務 $filename 處理完畢，已封存至 processed/。"
            echo "👀 繼續監控新任務..."
        fi
    done
    sleep 5
done
