# !/bin/bash


if [ ! -e "../log_test" ]; then
	mkdir ../log_test
fi

if [ ! -e "../backup_test" ]; then
	mkdir ../backup_test
fi
rm -rf ../log_test/* ../backup_test/*

#./tests/test_1.sh
#./tests/test_2.sh
#./tests/test_3.sh
./tests/test_4.sh

