#!/usr/bin/env bash
set -euo pipefail
if ! command -v ollama >/dev/null; then
  echo "Installing Ollama (Linux)..."; curl -fsSL https://ollama.com/install.sh | sh
fi
ollama --version
curl -sf localhost:11434/api/version >/dev/null || (nohup ollama serve >/tmp/ollama.log 2>&1 & sleep 3)
ollama pull qwen2.5:0.5b >/dev/null 2>&1
ollama list | grep -E "NAME|qwen2.5:0.5b"
