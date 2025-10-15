#!/bin/bash
#script.sh [start/stop] [path-to-log-dir] [path-to-backup-dir] [size-bound-for-backup] [count-of-remaining-log-files-after-backup] [check-interval]

MOUNT_DIR1=$2
MOUNT_DIR2=$3
BOUND=$4
N=$5
INTERVAL=$6
PIDFILE="/tmp/backup-logs.pid"
start_daemon() {
    if [ -f "$PIDFILE" ]; then
        local pid=$(cat $PIDFILE)
        if kill -0 "$pid" 2>/dev/null; then
            echo "Daemon is already started(PID: $pid)"
            return 1
        else
            echo "Deleting deprecated PID file"
            rm -f "$PIDFILE"
        fi
    fi
    
    echo "Daemong starting..."
    (
        while true; do
            check
            sleep $INTERVAL
        done
    ) &
    
    local daemon_pid=$!
    echo $daemon_pid > "$PIDFILE"
    echo "Daemon has been started with PID: $daemon_pid"
}


stop_daemon() {
    if [ -f "$PIDFILE" ]; then
        local pid=$(cat $PIDFILE)
        if kill -0 "$pid" 2>/dev/null; then
            # Посылаем сигнал завершения
            kill "$pid" 2>/dev/null
            # Даем время на завершение
            for i in {1..10}; do
                if ! kill -0 "$pid" 2>/dev/null; then
                    break
                fi
                sleep 1
            done
            # Если процесс все еще жив, убиваем принудительно
            if kill -0 "$pid" 2>/dev/null; then
                kill -9 "$pid" 2>/dev/null
                echo "Демон принудительно остановлен"
            else
                echo "Демон корректно остановлен"
            fi
            rm -f "$PIDFILE"
        else
            echo "Процесс с PID $pid не существует, удаляем PID файл"
            rm -f "$PIDFILE"
        fi
    else
        echo "Демон не запущен (PID файл не найден)"
    fi
}
check(){
read -r USED AVAILABLE SIZE PERCENT MOUNT <<< $(df "$MOUNT_DIR1" | awk 'NR==2 {print $3, $4, $2, $5, $6}')
RES=$(echo "scale=2; $USED / $SIZE * 100" | bc)
if [ $(echo "$RES >= $BOUND" | bc) -eq 1 ]; then

KEEP=$N
ARCHIVE_NAME="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

mkdir -p "$MOUNT_DIR2"

cd "$MOUNT_DIR1"

files_to_archive=$(ls -1tr | head -n -$KEEP)

if [ -n "$files_to_archive" ]; then
    
    tar -czf "$MOUNT_DIR2/$ARCHIVE_NAME" $files_to_archive

    # Удаляем заархивированные файлы
    rm $files_to_archive
    
    # echo "Заархивировано и перемещено: $MOUNT_DIR2/$ARCHIVE_NAME"
    # echo "Удалены файлы: $(echo "$files_to_archive" | wc -l)"
fi
    fi
}




case "$1" in
    start)
        start_daemon
        ;;
    stop)
        stop_daemon
        ;;
esac
