#!/bin/bash
# 啟動基礎服務：包含 Ollama 與 OpenClaw Gateway

WORKSPACE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "🚀 準備啟動 agents-hub 基礎服務..."

# 1. 確保 Ollama 服務有在執行
if ! pgrep -x "ollama" > /dev/null
then
    echo "啟動 Ollama 服務..."
    osascript -e "tell app \"Terminal\" to do script \"ollama serve\""
else
    echo "✅ Ollama 服務已在執行中。"
fi

# 2. 啟動領隊 OpenClaw Gateway
if ! pgrep -f "openclaw gateway" > /dev/null
then
    echo "啟動領隊 OpenClaw Gateway..."
    osascript -e "tell app \"Terminal\" to do script \"cd '$WORKSPACE_DIR' && openclaw gateway start\""
else
    echo "✅ 領隊 OpenClaw Gateway 已在執行中。"
fi

echo "🎉 啟動腳本執行完畢！"
