#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v node >/dev/null 2>&1; then
  echo "Error: node is required (>=20)."
  exit 1
fi

if ! command -v pnpm >/dev/null 2>&1; then
  echo "Error: pnpm is required (>=9)."
  exit 1
fi

export ELECTRON_MIRROR="${ELECTRON_MIRROR:-https://npmmirror.com/mirrors/electron/}"

echo "[setup] Installing workspace dependencies..."
pnpm install

echo "[setup] Ensuring Electron binary is installed..."
node node_modules/electron/install.js

if [[ ! -d "node_modules/electron/dist" ]]; then
  echo "Error: Electron binary not found at node_modules/electron/dist."
  exit 1
fi

echo "[setup] Done."
echo "[next] Start dev: pnpm dev:ui-tars"
echo "[note] macOS: enable Accessibility + Screen Recording permissions for UI-TARS Desktop/Electron."
