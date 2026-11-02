#!/bin/bash
# Використання: observe.sh URL [секунд] [інтервал] [затримка]
URL="$1"
DURATION="${2:-300}"
INTERVAL="${3:-10}"
MAX_LATENCY="${4:-1.0}"
failures=0
elapsed=0

while [ "$elapsed" -lt "$DURATION" ]; do
  result=$(curl -s -o /dev/null --max-time 5 \
    -w '%{http_code} %{time_total}' "$URL")
  code=${result% *}
  code=${code:-0}
  time=${result#* }
  slow=$(awk -v t="$time" -v m="$MAX_LATENCY" \
    'BEGIN { print (t > m) ? 1 : 0 }')
  bad=0
  [ "$code" -ge 500 ] && bad=1
  [ "$code" -eq 0 ] && bad=1
  [ "$slow" -eq 1 ] && bad=1
  if [ "$bad" -eq 1 ]; then
    failures=$((failures + 1))
    echo "FAIL ($failures): code=$code time=${time}s"
    [ "$failures" -ge 3 ] && exit 1
  else
    failures=0
    echo "OK: code=$code time=${time}s"
  fi
  sleep "$INTERVAL"
  elapsed=$((elapsed + INTERVAL))
done