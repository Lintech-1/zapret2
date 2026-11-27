#!/bin/sh
# остановка zapret2 для dinit: гасим демона и обёртку из start
set -e

ZAPRET_BASE="/opt/zapret2"
PIDFILE="/run/zapret2-dinit.pid"

"$ZAPRET_BASE/init.d/sysv/zapret2" stop

if [ -f "$PIDFILE" ]; then
	PID=$(cat "$PIDFILE")
	rm -f "$PIDFILE"
	if kill -0 "$PID" 2>/dev/null; then
		kill "$PID"
	fi
fi

exit 0
