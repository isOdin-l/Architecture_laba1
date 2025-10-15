# !/bin/bash

PATH_TO_LOG_DIR=$1
LOG_DIR_SIZE=$2
PATH_TO_BACKUP_DIR=$3
BACKUP_DIR_SIZE=$4
PERCENTEGE_DIR_OCCUP=$5
QUANTITY_FILES_AFTER_BACKUP=$6

echo "----- ALL TESTS START -----"


echo "..... Volumes initialization start ....."
../initilaze-log-and-backup-volumes.sh $PATH_TO_LOG_DIR $LOG_DIR_SIZE $PATH_TO_BACKUP_DIR $BACKUP_DIR_SIZE
echo "..... Volumes initialization end ....."





echo "..... Tests pipeline start ....."

./tests/test_1.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR $PERCENTEGE_DIR_OCCUP $QUANTITY_FILES_AFTER_BACKUP

echo "..... Tests pipeline end ....."


echo "..... Volumes cleaning start ....."
../delete-log-and-backup-volumes.sh $PATH_TO_LOG_DIR $PATH_TO_BACKUP_DIR
echo "..... Volumes cleaning end ....."



echo "----- ALL TESTS END -----"