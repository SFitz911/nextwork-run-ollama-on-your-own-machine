#!/usr/bin/env bash
set -euo pipefail
ollama create captain-byte -f Modelfile >/dev/null
ollama list | grep captain-byte
out=$(ollama run captain-byte "What is an S3 bucket?")
echo "captain-byte> $out"
echo "$out" | grep -Eiq "arr|matey|treasure|ship|sea|sail|ahoy" && echo "PASS: persona stays in character"
