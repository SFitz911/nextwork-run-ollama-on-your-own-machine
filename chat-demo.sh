#!/usr/bin/env bash
set -euo pipefail
echo "--- ollama run (CLI) ---"
ollama run qwen2.5:0.5b "In one sentence, what is cloud computing?"
echo "--- REST API: POST /api/generate ---"
curl -s localhost:11434/api/generate -d '{"model":"qwen2.5:0.5b","prompt":"Name three AWS services, comma separated.","stream":false,"options":{"temperature":0}}' \
  | python3 -c 'import sys,json;r=json.load(sys.stdin);print(r["response"].strip());print("[%d tokens in %.1fs, all on this machine]" % (r["eval_count"], r["total_duration"]/1e9))'
