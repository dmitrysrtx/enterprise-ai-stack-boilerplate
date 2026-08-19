#!/usr/bin/env bash

# =================================================================
# STACK HEALTH & DIAGNOSTICS CHECKER
# Auto-detects Host environment vs Container environment
# =================================================================

set -e

echo "🔍 Running AI Infrastructure Diagnostics..."
echo "--------------------------------------------------"

# Check Docker Daemon (or Container Execution Context)
if docker info > /dev/null 2>&1; then
    echo "✅ Docker Daemon: RUNNING (Host / Socket Access)"
    echo ""
    echo "📊 Active Containers Status:"
    docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}"
else
    echo "ℹ️ Running inside isolated container environment (Docker Socket not mounted)"
fi

echo ""
echo "🌐 Network Health Checks:"

check_service() {
    local name=$1
    shift
    local urls=("$@")
    local success=0

    for url in "${urls[@]}"; do
        if curl -s -m 2 "$url" > /dev/null 2>&1; then
            echo "  - $name: ✅ OPERATIONAL ($url)"
            success=1
            break
        fi
    done

    if [ $success -eq 0 ]; then
        echo "  - $name: ⚠️ UNREACHABLE (${urls[0]})"
    fi
}

check_service "Open WebUI" "http://127.0.0.1:3008/health" "http://open-webui:8080/health" "http://ai-open-webui:8080/health"
check_service "Hermes Agent" "http://127.0.0.1:3009" "http://hermes-agent:9119" "http://ai-hermes-agent:9119"
check_service "Ollama Engine" "http://127.0.0.1:11434/api/version" "http://ollama:11434/api/version" "http://ai-ollama-engine:11434/api/version"
check_service "OmniRoute Gateway" "http://127.0.0.1:20128" "http://omniroute-gateway:20128" "http://omniroute:20128"
check_service "Jupyter Analytics" "http://127.0.0.1:8888" "http://jupyter-analytics:8888" "http://ai-jupyter-analytics:8888"
check_service "Whisper STT" "http://127.0.0.1:8000/v1/models" "http://whisper-stt:8000/v1/models" "http://ai-whisper-stt:8000/v1/models"
check_service "Browserless Scraper" "http://127.0.0.1:3000/json" "http://browserless:3000/json" "http://ai-browserless-scraper:3000/json"
check_service "FileBrowser UI" "http://127.0.0.1:8082" "http://filebrowser:80" "http://ai-filebrowser:80"

echo "--------------------------------------------------"
echo "🎉 Infrastructure Health Check Completed."
