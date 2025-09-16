# !/bin/bash


if [ ! -e "../log_test" ]; then
	mkdir ../log_test
fi

if [ ! -e "../backup_test" ]; then
	mkdir ../backup_test
fi

#./test_1.sh
./test_2.sh
#./test_3.sh
#./test_4.sh

#rm -rf ../log_test/* ../backup_test/*
