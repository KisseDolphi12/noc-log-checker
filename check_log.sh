#!/bin/bash
LOG_FILE="${1:-app.log}"
TARGET_IP="${2:-1.1.1.1}"
TARGET_URL="${3:-https://example.com}"

EXIT_CODE=0

if [ ! -f "$LOG_FILE" ]; then
    echo "ERROR: file '$LOG_FILE' not found."
    echo "Usage: $0 [path_to_log] [target_ip] [target_url]"
    exit 2
fi

ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
echo "=== Check status $LOG_FILE ==="
if [ "$ERROR_COUNT" -gt 0 ]; then
    echo "Status: Alert! Found error: $ERROR_COUNT"
    grep "ERROR" "$LOG_FILE"
    EXIT_CODE=1
else
    echo "Status: OK."
fi

echo "=== Network check ($TARGET_IP) ==="
if ping -c 2 -W 2 "$TARGET_IP" >/dev/null 2>&1; then
    echo "Net: UP!"
else
    echo "Net: DOWN!"
    EXIT_CODE=1
fi

echo "=== HTTP check ($TARGET_URL) ==="
HTTP_CODE=$(curl -sSL -o /dev/null -w "%{http_code}" --max-time 5 "$TARGET_URL")
if [ "$HTTP_CODE" = "200" ]; then
    echo "HTTP: $HTTP_CODE (OK)"
else
    echo "HTTP: ${HTTP_CODE:-ERR} (ALERT)"
    EXIT_CODE=1
fi

exit "$EXIT_CODE"
