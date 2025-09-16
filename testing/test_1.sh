#!/bin/bash

TIME_CREATE=202509151100 # 2025.09.15 11:00 | YYYY.MM.DD HH:MM
EXP_LOG_FILES=("bigfile_2.bin" "bigfile_3.bin" "bigfile_4.bin" "bigfile_5.bin")
EXP_TAR_FILES=("bigfile_1.bin")

BCKP_ARCH_NAME="$TIME_CREATE.tar.gz"


echo "---------------TEST_1 START---------------"

# Генерируем 5 одинаковых файлов по 250МБ
for i in {1..5};do
	dd if=/dev/zero of=../log_test/bigfile_"$i".bin bs=1M count=250 status=none
	touch -t "$TIME_CREATE" ../log_test/bigfile_"$i".bin
	((++TIME_CREATE))
done

echo "INFO: $i data files has created"

#FOR TESTING
tar -czf ../backup_test/"$TIME_CREATE".tar.gz -C ../log_test bigfile_1.bin
rm ../log_test/bigfile_1.bin
#mv ../log/bigfile_2.bin ../log/bigfile_22.bin #TEST
#FOR TESTING

#запуск нашего ядра тестов
source test_core.sh

echo "---------------TEST_1 END---------------"
