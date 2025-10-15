# !/bin/bash
# ./run_tests.sh [path-to-LOG_DIR] [LOG-DIR-size(MB)] [path-to-BACKUP_DIR] [BACKUP_DIR-size(MB)]
# ./run_tests.sh ~/LOG 100 ~/BACKUP 300

PATH_TO_LOG_DIR=$1
PATH_TO_BACKUP_DIR=$3

LOG_DIR_SIZE=$2
BACKUP_DIR_SIZE=$4

PERCENTEGE_DIR_OCCUP=70
QUANTITY_FILES_AFTER_BACKUP=5
DEMON_CHECK_INTERVAL=1 # в секундах

# инициализация папок и демона
../initilaze-log-and-backup-volumes.sh $PATH_TO_LOG_DIR $LOG_DIR_SIZE $PATH_TO_BACKUP_DIR $BACKUP_DIR_SIZE && ../backup-logs.sh start $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP $DEMON_CHECK_INTERVAL


# запуск тестов
#for i in {1..4};do
#	source ./tests/test_"$i".sh "$PATH_TO_LOG_DIR" "$PATH_TO_BACKUP_DIR" "$LOG_DIR_SIZE"
#	rm -rf "$PATH_TO_LOG_DIR"/* "$PATH_TO_BACKUP_DIR"/*
#done

source ./tests/test_1.sh "$PATH_TO_LOG_DIR" "$PATH_TO_BACKUP_DIR" "$LOG_DIR_SIZE"
#./tests/test_2.sh
#./tests/test_3.sh
#./tests/test_4.sh

# остановка демона
../backup-logs.sh stop
# удаление папок
../delete-log-and-backup-volumes.sh "$PATH_TO_LOG_DIR" "$PATH_TO_BACKUP_DIR"
