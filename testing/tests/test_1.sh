#!/bin/bash

PATH_TO_LOG_DIR=$1
PATH_TO_BACKUP_DIR=$2
PERCENTEGE_DIR_OCCUP=$3
QUANTITY_FILES_AFTER_BACKUP=$4

TIME_CREATE=202509151100
EXP_LOG_FILES=$(jq ".log_exp[0]" ./jsons_logs/test_1.json)
EXP_TAR_FILES=$(jq ".tar_exp[0]" ./jsons_logs/test_1.json)


echo "---------------TEST_1 START---------------"

FILE_SIZE=5
c=0
for i in {10..1};do
	dd if=/dev/zero of="$PATH_TO_LOG_DIR"/bigfile_"$i".bin bs=1M count="$FILE_SIZE" status=none
	touch -t "$TIME_CREATE" "$PATH_TO_LOG_DIR"/bigfile_"$i".bin
	((++TIME_CREATE))
	((++c))
	sleep 0.2
done

# echo "INFO: $c data files has created"

../backup-logs.sh test $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP 0 "./jsons_logs/test_1.json"



#запуск нашего ядра тестов
source internal/test_core.sh

echo "---------------TEST_1 END---------------"
