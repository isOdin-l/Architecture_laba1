#!/bin/bash

# массивы входных данных
EXP_LOG_FILES=$(jq ".log_exp[0]" ./jsons_logs/test_$TEST_ID.json)
EXP_TAR_FILES=$(jq ".tar_exp[0]" ./jsons_logs/test_$TEST_ID.json)

IN_LOG_FILES=$(jq ".log_real" "./jsons_logs/test_$TEST_ID.json")
IN_TAR_FILES=$(jq ".tar_real" "./jsons_logs/test_$TEST_ID.json")

echo "===PASS===: Archive is created"

#проверка: равенство ДЛИН input и expectation LOG массивов
if [ ! "${#IN_LOG_FILES[@]}" -eq "${#EXP_LOG_FILES[@]}" ]; then
        echo "---ERROR---: Input и Expectation LOG массивы не равны: по длине"
    echo "IN: ${#IN_LOG_FILES[@]} EXP: ${#EXP_LOG_FILES[@]}"
        exit
fi
echo "===PASS===: length of LOG arrays equal"


#проверка: равенство ЭЛЕМЕНТОВ input и expecation LOG массивов
for i in "${!IN_LOG_FILES[@]}";do
        if [ "${IN_LOG_FILES[$i]}" != "${EXP_LOG_FILES[$i]}" ]; then
                echo "---ERROR---: Разные элементы в LOG массивах"
        echo "IN: ${IN_LOG_FILES[$i]} EXP: ${EXP_LOG_FILES[$i]}"
        exit
        fi
done
echo "===PASS===: in_log equal exp_log"


#проверка: равенство ДЛИН input и expectation TAR массивов
if [ ! "${#IN_TAR_FILES[@]}" -eq "${#EXP_TAR_FILES[@]}" ]; then
        echo "---ERROR---: Input и Expectation TAR массивы не равны: по длине"
        echo "IN: ${#IN_TAR_FILES[@]} EXP: ${#EXP_TAR_FILES[@]}"
        exit
fi
echo "===PASS===: length of TAR arrays equal"

#проверка: равенство ЭЛЕМЕНТОВ input и expecation TAR массивов
for i in "${!IN_TAR_FILES[@]}";do
        if [ "${IN_TAR_FILES[$i]}" != "${EXP_TAR_FILES[$i]}" ]; then
                echo "---ERROR---: Разные элементы в TAR массивах"
                echo "IN: ${IN_TAR_FILES[$i]} EXP: ${EXP_TAR_FILES[$i]}"
        exit
        fi
done
echo "===PASS===: in_tar equal exp_tar"


echo "RESULT: PASS "