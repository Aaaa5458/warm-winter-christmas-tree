#!/usr/bin/env bash
# 复现部署：拉取上游源码、拼合增强补丁并本地运行
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${1:-/tmp/warm-winter-enhanced}"
rm -rf "$WORK"
git clone --depth 1 https://github.com/Feng-PH/warm-winter-christmas-tree.git "$WORK"
cat "$ROOT"/enhance/bundle.part*.txt | tr -d '\r\n' | base64 -d | xz -d > "$WORK.enh.patch"
cd "$WORK"
git apply -p1 "$WORK.enh.patch"
npm ci
npm run dev
