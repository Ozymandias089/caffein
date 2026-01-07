#!/usr/bin/env bash
set -euo pipefail

# ===============================
# 설정
# ===============================
BASE_URL="https://your-api-address.onrender.com"
ENDPOINT="/api/health"
API_NAME="health"
INTERVAL_SEC=300   # 5분

# 스크립트 위치 기준으로 로그 저장
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$ROOT_DIR/logs"

mkdir -p "$LOG_DIR"

echo "[caffein] started"
echo "[caffein] target: ${BASE_URL}${ENDPOINT}"
echo "[caffein] interval: ${INTERVAL_SEC}s"
echo "[caffein] log dir: ${LOG_DIR}"
echo

# ===============================
# 루프
# ===============================
while true; do
  NOW="$(date '+%Y-%m-%d %H:%M:%S')"
  DAY="$(date '+%Y-%m-%d')"
  LOG_FILE="$LOG_DIR/${DAY}-${API_NAME}.txt"

  # curl 결과
  RESULT="$(curl -sS -o /dev/null \
    -w 'status=%{http_code} time=%{time_total}' \
    "${BASE_URL}${ENDPOINT}" || true)"

  STATUS="$(echo "$RESULT" | sed -n 's/.*status=\([0-9][0-9][0-9]\).*/\1/p')"
  TIME="$(echo "$RESULT" | sed -n 's/.*time=\([0-9.]*\).*/\1/p')"

  # curl 자체 실패
  if [[ -z "${STATUS:-}" ]]; then
    STATUS="000"
    TIME="-"
  fi

  LINE="${NOW}-${API_NAME}-${STATUS}"

  # 터미널 로그
  echo "[${NOW}] ${API_NAME} status=${STATUS} time=${TIME}s"

  # 실패 시 경고 출력
  if [[ "$STATUS" != "200" ]]; then
    echo "[WARN] ${LINE}"
  fi

  # 파일 append
  echo "$LINE" >> "$LOG_FILE"

  sleep "$INTERVAL_SEC"
done

