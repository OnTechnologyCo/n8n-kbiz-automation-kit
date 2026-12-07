#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ ! -f ".env" ]; then
  cp .env.example .env
  echo "[안내] .env 파일이 생성되었습니다. API 키를 입력한 뒤 다시 실행하세요."
  exit 0
fi
docker compose up -d
echo "[완료] K-Biz n8n 실행됨: http://localhost:${N8N_PORT:-5678}"
