#!/bin/bash

# массивы входных данных
IN_LOG_FILES=()
IN_TAR_FILES=()


if [ ! -e "../backup_test/$BCKP_ARCH_NAME" ]; then
        echo "---ERROR---: Archive didn't create"
        exit
fi

echo "===PASS===: Archive is created"

source internal/sort_LogTar.sh #сортируем файлы из log_test и архива и записываем их в массивы


#проверка: равенство ДЛИН input и expectation LOG массивов
if [ ! "${#IN_LOG_FILES[@]}" -eq "${#EXP_LOG_FILES[@]}" ]; then
        echo "---ERROR---: Input и Expectation LOG массивы не равны: по длине"
	echo "IN: ${#IN_LOG_FILES[@]} EXP: ${#EXP_LOG_FILES[@]}"
	echo "IN: ${IN_LOG_FILES[@]}"
	echo "EXP: ${EXP_LOG_FILES[@]}"
        exit
fi
echo "===PASS===: length of LOG arrays equal"


#проверка: равенство ЭЛЕМЕНТОВ input и expecation LOG массивов
for i in "${!IN_LOG_FILES[@]}";do
        if [ "${IN_LOG_FILES[$i]}" != "${EXP_LOG_FILES[$i]}" ]; then
                echo "---ERROR---: Разные элементы в LOG массивах"
		echo "IN: ${IN_LOG_FILES[$i]} EXP: ${EXP_LOG_FILES[$i]}"
                echo "IN: ${IN_LOG_FILES[@]}"
		echo "EXP: ${EXP_LOG_FILES[@]}"
		exit
        fi
done
echo "===PASS===: in_log equal exp_log"


#проверка: равенство ДЛИН input и expectation TAR массивов
if [ ! "${#IN_TAR_FILES[@]}" -eq "${#EXP_TAR_FILES[@]}" ]; then
        echo "---ERROR---: Input и Expectation TAR массивы не равны: по длине"
        echo "IN: ${#IN_TAR_FILES[@]} EXP: ${#EXP_TAR_FILES[@]}"
	echo "IN: ${IN_TAR_FILES[@]}"
	echo "EXP: ${EXP_TAR_FILES[@]}"
        exit
fi
echo "===PASS===: length of TAR arrays equal"

#проверка: равенство ЭЛЕМЕНТОВ input и expecation TAR массивов
for i in "${!IN_TAR_FILES[@]}";do
        if [ "${IN_TAR_FILES[$i]}" != "${EXP_TAR_FILES[$i]}" ]; then
                echo "---ERROR---: Разные элементы в TAR массивах: ${IN_TAR_FILES[$i]} ${EXP_TAR_FILES[$i]}"
                echo "IN: ${IN_TAR_FILES[$i]} EXP: ${EXP_TAR_FILES[$i]}"
                echo "IN: ${IN_TAR_FILES[@]}"
		echo "EXP: ${EXP_TAR_FILES[@]}"
		exit
        fi
done
echo "===PASS===: in_tar equal exp_tar"


echo "RESULT: PASS "
