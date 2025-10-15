#!/bin/bash




TIME_CREATE=202509151100 # 2025.09.15 11:00 | YYYY.MM.DD HH:MM
EXP_LOG_FILES=("bigfile_4.bin" "bigfile_3.bin" "bigfile_2.bin" "bigfile_1.bin")
EXP_TAR_FILES=("bigfile_5.bin")

BCKP_ARCH_NAME="$TIME_CREATE.tar.gz" # TODO: изменить потому что беда


echo "---------------TEST_1 START---------------"

# Генерируем 5 одинаковых файлов по 250МБ с номерами в обратном порядке
c=0
for i in {5..1};do
	dd if=/dev/zero of=../log_test/bigfile_"$i".bin bs=1M count=250 status=none
	touch -t "$TIME_CREATE" ../log_test/bigfile_"$i".bin
	((++TIME_CREATE))
	((++c))
done

echo "INFO: $c data files has created"

#FOR TESTING
tar -czf ../backup_test/"$BCKP_ARCH_NAME" -C ../log_test bigfile_5.bin
rm ../log_test/bigfile_5.bin
#mv ../log/bigfile_2.bin ../log/bigfile_22.bin #TEST
#FOR TESTING

#запуск нашего ядра тестов
source internal/test_core.sh

echo "---------------TEST_1 END---------------"
