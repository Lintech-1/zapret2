#!/bin/sh
# zapret2 под dinit: sysv-скрипт фонит демона и выходит,
# поэтому держим живой процесс и следим за nfqws2
set -e

ZAPRET_BASE="/opt/zapret2"
CONFIG_FILE="$ZAPRET_BASE/config"
PIDFILE="/run/zapret2-dinit.pid"

cleanup() {
	echo "Остановка zapret2..."
	"$ZAPRET_BASE/init.d/sysv/zapret2" stop
	rm -f "$PIDFILE"
	exit 0
}

trap cleanup TERM INT

if [ ! -f "$CONFIG_FILE" ]; then
	echo "Нет $CONFIG_FILE"
	exit 1
fi

cd "$ZAPRET_BASE"
"$ZAPRET_BASE/init.d/sysv/zapret2" start

echo $$ > "$PIDFILE"

echo "zapret2 запущен, жду..."
while true; do
	sleep 60
	if ! pgrep -f "nfqws2" >/dev/null; then
		echo "nfqws2 не найден, перезапуск..."
		"$ZAPRET_BASE/init.d/sysv/zapret2" start
	fi
done
