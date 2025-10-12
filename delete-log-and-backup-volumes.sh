#!/bin/bash
#./clear.sh /home/maksim/Desktop /home/maksim/Desktop

CONTAINER1="$1/log.img"
CONTAINER2="$2/backup.img"
MOUNT_DIR1="$1/LOG"
MOUNT_DIR2="$2/BACKUP"
umount $MOUNT_DIR1
umount $MOUNT_DIR2
rm $CONTAINER1 $CONTAINER2
rm -R $MOUNT_DIR1 $MOUNT_DIR2
yes | trash-empty

