#!/bin/bash
LOG_FILE="${1:-app.log}"
TARGET_IP="${2:-1.1.1.1}"

if [  ! -f "$LOG_FILE" ]; then
echo "Error: file '$LOG_FILE' not found."
echo "Usage: $0 <path_to_log> [target_ip]"
exit 1
fi

ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
echo "=== Check status $LOG_FILE ==="
if [ "$ERROR_COUNT" -gt 0 ]; then
echo  "Status: Alert! Found error: $ERROR_COUNT"
grep "ERROR" "$LOG_FILE"
else
echo "Status: OK. No Errors."
fi

echo "=== Network check ($TARGET_IP) ==="
if ping -c 2 -W 2 "$TARGET_IP" >/dev/null 2>&1; then
echo "Net: UP"
else
echo "Net: DOWN"
fi
