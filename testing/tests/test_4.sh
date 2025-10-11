#!/bin/bash

TIME_CREATE=202509151400 # 2025.09.15 13:00 | YYYY.MM.DD HH:MM
EXP_LOG_FILES=("bigfile_11.bin")
EXP_TAR_FILES=("bigfile_1.bin" "bigfile_2.bin" "bigfile_3.bin" "bigfile_4.bin" "bigfile_5.bin" "bigfile_6.bin"
"bigfile_7.bin" "bigfile_8.bin" "bigfile_9.bin" "bigfile_10.bin")

BCKP_ARCH_NAME="$TIME_CREATE.tar.gz"


echo "---------------TEST_4 START---------------"

# Генерируем 10 маленьких файлов и 1 большой

for i in {1..10};do
	dd if=/dev/zero of=../log_test/bigfile_"$i".bin bs=1M count=100 status=none
	touch -t "$TIME_CREATE" ../log_test/bigfile_"$i".bin
	((++TIME_CREATE))
done

((++i))
dd if=/dev/zero of=../log_test/bigfile_"$i".bin bs=1G count=1 status=none
touch -t "$TIME_CREATE" ../log_test/bigfile_"$i".bin

echo "INFO: $i data files has created"

#FOR TESTING
tar -czf ../backup_test/"$BCKP_ARCH_NAME" -C ../log_test bigfile_1.bin bigfile_2.bin bigfile_3.bin bigfile_4.bin bigfile_5.bin bigfile_6.bin bigfile_7.bin bigfile_8.bin bigfile_9.bin bigfile_10.bin
rm ../log_test/bigfile_1.bin
rm ../log_test/bigfile_2.bin
rm ../log_test/bigfile_3.bin
rm ../log_test/bigfile_4.bin
rm ../log_test/bigfile_5.bin
rm ../log_test/bigfile_6.bin
rm ../log_test/bigfile_7.bin
rm ../log_test/bigfile_8.bin
rm ../log_test/bigfile_9.bin
rm ../log_test/bigfile_10.bin
#FOR TESTING

#запуск нашего ядра тестов
source internal/test_core.sh

echo "---------------TEST_4 END---------------"
