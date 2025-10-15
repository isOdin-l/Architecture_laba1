#!/bin/bash


PATH_TO_LOG_DIR=$1
PATH_TO_BACKUP_DIR=$2

LOG_DIR_SIZE=$3


TIME_CREATE=202509151100 # 2025.09.15 11:00 | YYYY.MM.DD HH:MM
EXP_LOG_FILES=$(jq ".log_exp" "./jsons_logs/test_1.json")
EXP_TAR_FILES=$(jq ".tar_exp" "./jsons_logs/test_1.json")


echo "---------------TEST_1 START---------------"

# Генерируем 5 одинаковых файлов по 250МБ с номерами в обратном порядке
#FILE_SIZE=$(echo "scale=2; $LOG_DIR_SIZE / 10" | bc)
FILE_SIZE=$((LOF_DIR_SIZE / 10))
c=0
for i in {10..1};do
	dd if=/dev/zero of="$PATH_TO_LOG_DIR"/bigfile_"$i".bin bs=1M count="$FILE_SIZE" status=none
	touch -t "$TIME_CREATE" "$PATH_TO_LOG_DIR"/bigfile_"$i".bin
	((++TIME_CREATE))
	((++c))
	sleep 0.2
done

echo "INFO: $c data files has created"

#FOR TESTING
#tar -czf ../backup_test/"$BCKP_ARCH_NAME" -C ../log_test bigfile_5.bin
#rm ../log_test/bigfile_5.bin
#mv ../log/bigfile_2.bin ../log/bigfile_22.bin #TEST
#FOR TESTING

#запуск нашего ядра тестов
source internal/test_core.sh

echo "---------------TEST_1 END---------------"
