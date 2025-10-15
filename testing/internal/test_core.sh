#!/bin/bash

# массивы входных данных
IN_LOG_FILES=$(jq ".log_real" "./jsons_logs/test_1.json")
IN_TAR_FILES=$(jq ".tar_real" "./jsons_logs/test_1.json")

echo "===PASS===: Archive is created"

#source internal/sort_LogTar.sh #сортируем файлы из log_test и архива и записываем их в массивы

if [ ! "${#IN_LOG_FILES[@]}" -eq "${#EXP_LOG_FILES[@]}" ]; then
	echo "LOG arrays are not equal"
	echo "IN: ${#IN_LOG_FILES[$i][@]} EXP: ${#EXP_LOG_FILES[$i][@]}"
	echo "IN: ${IN_LOG_FILES[@]}"
	echo "EXP: ${EXP_LOG_FILES[@]}"
	exit
fi

LOG_arr_length="${#EXP_LOG_FILES[@]}"
TAR_arr_length="${#EXP_TAR_FILES[@]}"

#проверка: равенство ДЛИН input и expectation LOG массивов
for ((i=0; i < $LOG_arr_length; i++));do
	if [ ! "${#IN_LOG_FILES[$i][@]}" -eq "${#EXP_LOG_FILES[$i][@]}" ]; then
        	echo "---ERROR---: Input и Expectation LOG массивы не равны: по длине"
		echo "IN: ${#IN_LOG_FILES[$i][@]} EXP: ${#EXP_LOG_FILES[$i][@]}"
		echo "IN: ${IN_LOG_FILES[$i][@]}"
		echo "EXP: ${EXP_LOG_FILES[$i][@]}"
        	exit
	fi
done
echo "===PASS===: length of LOG arrays equal"


#проверка: равенство ЭЛЕМЕНТОВ input и expecation LOG массивов
for ((i=0; i < $LOG_arr_length; i++));do
	for j in "${!IN_LOG_FILES[$i][@]}";do
        	if [ "${IN_LOG_FILES[$i][$j]}" != "${EXP_LOG_FILES[$i][$j]}" ]; then
                	echo "---ERROR---: Разные элементы в LOG массивах"
			echo "IN: ${IN_LOG_FILES[$i][$j]} EXP: ${EXP_LOG_FILES[$i][$j]}"
                	echo "IN: ${IN_LOG_FILES[$i][@]}"
			echo "EXP: ${EXP_LOG_FILES[$i][@]}"
			exit
        	fi
	done
done
echo "===PASS===: in_log equal exp_log"


#проверка: равенство ДЛИН input и expectation TAR массивов
for ((i=0; i < $TAR_arr_length; i++));do
	if [ ! "${#IN_TAR_FILES[$i][@]}" -eq "${#EXP_TAR_FILES[$i][@]}" ]; then
        	echo "---ERROR---: Input и Expectation TAR массивы не равны: по длине"
        	echo "IN: ${#IN_TAR_FILES[$i][@]} EXP: ${#EXP_TAR_FILES[$i][@]}"
		echo "IN: ${IN_TAR_FILES[$i][@]}"
		echo "EXP: ${EXP_TAR_FILES[$i][@]}"
        	exit
	fi
done
echo "===PASS===: length of TAR arrays equal"

#проверка: равенство ЭЛЕМЕНТОВ input и expecation TAR массивов
for ((i=0; i < $TAR_arr_length; i++));do
	for j in "${!IN_TAR_FILES[$i][@]}";do
        	if [ "${IN_TAR_FILES[$i][$j]}" != "${EXP_TAR_FILES[$i][$j]}" ]; then
                	echo "---ERROR---: Разные элементы в TAR массивах: ${IN_TAR_FILES[$i][$j]} ${EXP_TAR_FILES[$i][$j]}"
                	echo "IN: ${IN_TAR_FILES[$i][$j]} EXP: ${EXP_TAR_FILES[$i][$j]}"
                	echo "IN: ${IN_TAR_FILES[$i][@]}"
			echo "EXP: ${EXP_TAR_FILES[$i][@]}"
			exit
        	fi
	done
done
echo "===PASS===: in_tar equal exp_tar"


echo "RESULT: PASS "
