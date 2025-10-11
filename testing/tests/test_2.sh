#!/bin/bash

TIME_CREATE=202509151200 # 2025.09.15 12:00 | YYYY.MM.DD HH:MM
EXP_LOG_FILES=("bigfile_6.bin" "bigfile_7.bin" "bigfile_8.bin" "bigfile_9.bin" "bigfile_10.bin" "bigfile_11.bin"
"bigfile_12.bin" "bigfile_13.bin" "bigfile_14.bin" "bigfile_15.bin" "bigfile_16.bin" "bigfile_17.bin"
"bigfile_18.bin" "bigfile_19.bin" "bigfile_20.bin")

EXP_TAR_FILES=("bigfile_1.bin" "bigfile_2.bin" "bigfile_3.bin" "bigfile_4.bin" "bigfile_5.bin")

BCKP_ARCH_NAME="$TIME_CREATE.tar.gz"


echo "---------------TEST_2 START---------------"

# Генерируем 20 одинаковых файлов по 100МБ
for i in {1..20};do
	dd if=/dev/zero of=../log_test/bigfile_"$i".bin bs=1M count=100 status=none
	touch -t "$TIME_CREATE" ../log_test/bigfile_"$i".bin
	((++TIME_CREATE))
done

echo "INFO: $i data files has created"

#FOR TESTING
tar -czf ../backup_test/"$BCKP_ARCH_NAME"  -C ../log_test bigfile_1.bin bigfile_2.bin bigfile_3.bin bigfile_4.bin bigfile_5.bin 
rm ../log_test/bigfile_1.bin  #TEST
rm ../log_test/bigfile_2.bin  #TEST
rm ../log_test/bigfile_3.bin  #TEST
rm ../log_test/bigfile_4.bin  #TEST
rm ../log_test/bigfile_5.bin  #TEST
# ./run_program.sh
#FOR TESTING

#запуск нашего тестового шаблона
source internal/test_core.sh

echo "---------------TEST_2 END---------------"
