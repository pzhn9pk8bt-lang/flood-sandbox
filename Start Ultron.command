#!/bin/bash
# Double-click on a Mac: installs what Ultron needs in this folder, then starts it.
# Press Control-C in this window to stop Ultron.
#   --setup    choose your AI and enter its key again
#   --rebuild  build the Ultron window again (after an update)
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:$PATH"
MODEL="qwen3.5:2b"
URL="http://127.0.0.1:8000"
CONFIG="${OPENJARVIS_HOME:-$HOME/.openjarvis}/config.toml"

if [ $# -eq 0 ] && curl -fsS -m 3 "$URL/health" >/dev/null 2>&1; then
  echo "Something is already running at $URL. Opening it."
  open "$URL/ultron"
  exit 0
fi

missing=()
for tool in uv node ollama; do
  command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
done
if [ ${#missing[@]} -gt 0 ]; then
  echo "Missing: ${missing[*]}"
  echo "Install Homebrew from https://brew.sh, then run:"
  echo "  brew install ${missing[*]}"
  echo "Then open this file again."
  exit 1
fi

extras=(--extra desktop --extra ultron-desktop --extra browser)
# The extra "voice" package needs PyTorch, which no longer supports Intel Macs.
[ "$(uname -m)" = "arm64" ] && extras+=(--extra voice)
echo "Installing Python packages (the first time takes a few minutes)..."
uv sync --locked --python 3.12 "${extras[@]}"

if [ ! -f src/ultron/server/static/index.html ] || [ "${1:-}" = "--rebuild" ]; then
  echo "Building the Ultron window..."
  (cd frontend && npx -y npm@11.19.0 ci && npm run build)
fi

if ! curl -fsS -m 3 http://127.0.0.1:11434/api/version >/dev/null 2>&1; then
  echo "Starting Ollama..."
  nohup ollama serve >/tmp/ultron-ollama.log 2>&1 &
  for _ in $(seq 30); do
    curl -fsS -m 2 http://127.0.0.1:11434/api/version >/dev/null 2>&1 && break
    sleep 1
  done
fi
ollama show "$MODEL" >/dev/null 2>&1 || ollama pull "$MODEL"

# Only the first time: never overwrite settings you already have.
[ -f "$CONFIG" ] || .venv/bin/ultron init --engine ollama --no-download --no-analytics --force

# The first time (or with --setup) this asks which AI to use. Every question can be skipped.
setup=(--no-start)
[ "${1:-}" = "--setup" ] && setup+=(--setup)
.venv/bin/python -m ultron.launcher "${setup[@]}"

(
  for _ in $(seq 120); do
    if curl -fsS -m 2 "$URL/health" >/dev/null 2>&1; then
      open "$URL/ultron"
      break
    fi
    sleep 1
  done
) &
echo "Starting Ultron at $URL/ultron"
# The server takes the AI choice and keys from the environment. Python reads the keys file,
# so nothing in it is ever run as a shell command.
exec .venv/bin/python -c '
import os, sys
from ultron.first_run import read_keys
for name, value in read_keys().items():
    if value:
        os.environ.setdefault(name, value)
os.execv(sys.argv[1], sys.argv[1:])
' .venv/bin/ultron serve --host 127.0.0.1 --port 8000 --model "$MODEL"
