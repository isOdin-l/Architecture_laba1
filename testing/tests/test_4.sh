#!/bin/bash
TEST_ID=4
PATH_TO_LOG_DIR=$1
PATH_TO_BACKUP_DIR=$2
PERCENTEGE_DIR_OCCUP=$3
QUANTITY_FILES_AFTER_BACKUP=$4

TIME_CREATE=202509151200


echo "---------------TEST_4 START---------------"

for i in {1..10};do
	dd if=/dev/zero of="$PATH_TO_LOG_DIR"/bigfile_"$i".bin bs=1M count=1 status=none
	touch -t "$TIME_CREATE" "$PATH_TO_LOG_DIR"/bigfile_"$i".bin
	((++TIME_CREATE))
	sleep 0.2
done

../backup-logs.sh test $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP 0 "./jsons_logs/test_4.json"

#запуск нашего тестового шаблона

source internal/test_core.sh

echo "---------------TEST_4 END---------------"
