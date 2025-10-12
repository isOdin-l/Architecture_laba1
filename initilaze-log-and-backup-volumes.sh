#!/bin/bash
# script.sh [path-to-create-log-dir] [size-log-dir(MB)] [path-to-create-backup-dir] [size-backup-dir(MB)] 
# ./initilazier-log-and-backup-volumes.sh /home/maksim/Desktop/LOG 100 /home/maksim/Desktop/BACKUP 300
#Images for disks
CONTAINER1="$1/log.img"
CONTAINER2="$3/backup.img"
#Dirs
MOUNT_DIR1="$1/LOG"
MOUNT_DIR2="$3/BACKUP"
#Sizes
SIZE1=$2
SIZE2=$4
#Dir and FS images creation
touch $CONTAINER1
touch $CONTAINER2
chmod 777 $CONTAINER1
chmod 777 $CONTAINER2

mkdir $MOUNT_DIR1
mkdir $MOUNT_DIR2
#Initilizing empty FS
dd if=/dev/zero of=$CONTAINER1 bs=1M count=$SIZE1
dd if=/dev/zero of=$CONTAINER2 bs=1M count=$SIZE2
#Initilizing ext4 FS
mkfs.ext4 -F $CONTAINER1
mkfs.ext4 -F $CONTAINER2
#Mouning
mount $CONTAINER1 $MOUNT_DIR1
mount $CONTAINER2 $MOUNT_DIR2
