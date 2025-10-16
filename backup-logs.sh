#!/bin/bash

MOUNT_DIR1=$2
MOUNT_DIR2=$3
BOUND=$4
N=$5
INTERVAL=$6
PIDFILE="/tmp/backup-logs.pid"
JSON_FILE=$7

start_daemon() {
    if [ -f "$PIDFILE" ]; then
        local pid=$(cat $PIDFILE)
        if kill -0 "$pid" 2>/dev/null; then
            echo "Already started(PID: $pid)"
            return 1
        else
            echo "Deleting deprecated PID file"
            rm -f "$PIDFILE"
        fi
    fi
    
    echo "Starting..."
    (
        while true; do
            check
            sleep $INTERVAL
        done
    ) &
    
    local daemon_pid=$!
    echo $daemon_pid > "$PIDFILE"
    echo "Script has been started with PID: $daemon_pid"
}


stop_daemon() {
    if [ -f "$PIDFILE" ]; then
        local pid=$(cat $PIDFILE)
        if kill -0 "$pid" 2>/dev/null; then
            kill "$pid" 2>/dev/null
            for i in {1..10}; do
                if ! kill -0 "$pid" 2>/dev/null; then
                    break
                fi
                sleep 1
            done
            if kill -0 "$pid" 2>/dev/null; then
                kill -9 "$pid" 2>/dev/null
                echo "Scripts is stopped incorrect"
            else
                echo "Scripts is stopped correct"
            fi
            rm -f "$PIDFILE"
        else
            echo "There is no process with pid = $pid, deleate PID file"
            rm -f "$PIDFILE"
        fi
    else
        echo "Script is not started, there is no PID file"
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
    rm $files_to_archive
fi
    fi
}

test(){
    read -r USED AVAILABLE SIZE PERCENT MOUNT <<< $(df "$MOUNT_DIR1" | awk 'NR==2 {print $3, $4, $2, $5, $6}')
    RES=$(echo "scale=2; $USED / $SIZE * 100" | bc)
    if [ $(echo "$RES >= $BOUND" | bc) -eq 1 ]; then

        KEEP=$N
        ARCHIVE_NAME="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

        mkdir -p "$MOUNT_DIR2"

        files_to_archive=$(ls -1tr "$MOUNT_DIR1" | grep -v 'lost+found' | head -n -$KEEP)
        remaining_files=$(ls -1tr "$MOUNT_DIR1" | grep -v 'lost+found' | tail -n $KEEP)

        if [ -n "$files_to_archive" ]; then
            echo "$files_to_archive" | tar -czf "$MOUNT_DIR2/$ARCHIVE_NAME" -C "$MOUNT_DIR1" -T -
            
            echo "$files_to_archive" | while read -r file; do
                rm -f "$MOUNT_DIR1/$file"
            done
            
            JSON_CONTENT=$(jq --argjson log_real "$(echo "$remaining_files" | jq -R -s -c 'split("\n") | map(select(. != ""))')" \
                              --argjson tar_real "$(echo "$files_to_archive" | jq -R -s -c 'split("\n") | map(select(. != ""))')" \
                              '.log_real = $log_real | .tar_real = $tar_real' "$JSON_FILE")
            echo "$JSON_CONTENT" > "$JSON_FILE"
        fi
    fi
}

# Tests: sudo ./run_tests.sh ~/Desktop/tests/LOG 100 ~/Desktop/tests/BACKUP 300

# Folders creating: sudo ./initilaze-log-and-backup-volumes.sh /home/maksim/Desktop/LOG 100 /home/maksim/Desktop/BACKUP 300
# Start script: sudo ./backup-logs.sh start /home/maksim/Desktop/LOG /home/maksim/Desktop/BACKUP 50 3 1
# Create logs: sudo ./logger.sh /home/maksim/Desktop/LOG
# Stop script: ./backup-logs.sh stop

# up zip tar -tzvf

case "$1" in
    start)
        start_daemon
        ;;
    stop)
        stop_daemon
        ;;
    test)
        test
        ;;
esac
