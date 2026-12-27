#!/usr/bin/env bash
# 星航跨境ERP（NovaEcom ERP）一键本地体验：H2 内存库 + 演示数据 + Vite 前端
set -euo pipefail
cd "$(dirname "$0")"

if [ -z "${JAVA_HOME:-}" ]; then
  for d in .tools/jdk-* ../.tools/jdk-*; do
    [ -d "$d" ] && export JAVA_HOME="$(cd "$d" && pwd)" && break
  done
fi
if [ -z "${JAVA_HOME:-}" ] || [ ! -x "$JAVA_HOME/bin/java" ]; then
  echo "[ERROR] JDK 17 not found. Set JAVA_HOME to a JDK 17 directory."
  exit 1
fi
export PATH="$JAVA_HOME/bin:$PATH"

echo "[1/3] Starting backend (H2 + demo data) on http://localhost:8080/api ..."
if command -v osascript >/dev/null 2>&1; then
  osascript -e "tell application \"Terminal\" to do script \"cd '$(pwd)' && JAVA_HOME='$JAVA_HOME' ./gradlew bootTestRun --no-daemon\"" >/dev/null
elif command -v x-terminal-emulator >/dev/null 2>&1; then
  x-terminal-emulator -e bash -c "cd '$(pwd)' && JAVA_HOME='$JAVA_HOME' ./gradlew bootTestRun --no-daemon" &
else
  JAVA_HOME="$JAVA_HOME" ./gradlew bootTestRun --no-daemon &
fi

echo "[2/3] Checking frontend dependencies ..."
cd lemon-web
if [ ! -d node_modules ]; then
  npm install --no-audit --no-fund
fi

echo "[3/3] Starting frontend at http://localhost:5173 ..."
if command -v open >/dev/null 2>&1; then
  (sleep 3 && open http://localhost:5173) &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 3 && xdg-open http://localhost:5173) &
fi
npm run dev
