# !/bin/bash

PATH_TO_LOG_DIR=$1
LOG_DIR_SIZE=$2
PATH_TO_BACKUP_DIR=$3
BACKUP_DIR_SIZE=$4
echo "----- ALL TESTS START -----"


echo "..... Volumes initialization start ....."
../initilaze-log-and-backup-volumes.sh $PATH_TO_LOG_DIR $LOG_DIR_SIZE $PATH_TO_BACKUP_DIR $BACKUP_DIR_SIZE
echo "..... Volumes initialization end ....."



for json_file in ./jsons_logs/*.json; do
    if [ -f "$json_file" ]; then
        jq '.log_real = [] | .tar_real = []' "$json_file" > temp.json && mv temp.json "$json_file"
    fi
done

echo "..... Tests pipeline start ....."


#!!!! after each test we can erase the folder 
PERCENTEGE_DIR_OCCUP=50
QUANTITY_FILES_AFTER_BACKUP=2
./tests/test_1.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP

PERCENTEGE_DIR_OCCUP=10
QUANTITY_FILES_AFTER_BACKUP=50
./tests/test_2.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP

PERCENTEGE_DIR_OCCUP=20
QUANTITY_FILES_AFTER_BACKUP=10
./tests/test_3.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP

PERCENTEGE_DIR_OCCUP=5
QUANTITY_FILES_AFTER_BACKUP=0
./tests/test_4.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP

PERCENTEGE_DIR_OCCUP=80
QUANTITY_FILES_AFTER_BACKUP=10
./tests/test_5.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP

echo "..... Tests pipeline end ....."


echo "..... Volumes cleaning start ....."
../delete-log-and-backup-volumes.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR
# rm -rf $PATH_TO_LOG_DIR/* $PATH_TO_BACKUP_DIR/*
echo "..... Volumes cleaning end ....."



echo "----- ALL TESTS END -----"