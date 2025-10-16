#!/bin/bash
TEST_ID=1
PATH_TO_LOG_DIR=$1
PATH_TO_BACKUP_DIR=$2
PERCENTEGE_DIR_OCCUP=$3
QUANTITY_FILES_AFTER_BACKUP=$4

TIME_CREATE=202509151100

echo "---------------TEST_1 START---------------"
# 7 10mb  amount: 70mb
FILE_SIZE=10
c=0
for i in {1..7};do
	dd if=/dev/zero of="$PATH_TO_LOG_DIR"/bigfile_"$i".bin bs=1M count="$FILE_SIZE" status=none
	sleep 0.0005
done

../backup-logs.sh test $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP 0 "./jsons_logs/test_1.json"


#запуск нашего ядра тестов
source internal/test_core.sh

echo "---------------TEST_1 END---------------"
