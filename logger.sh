#!/bin/bash
TESTDIR=$1
for i in {1..1000}; do
    dd if=/dev/zero of=$TESTDIR/bigfile_"$i".bin bs=1M count=3 status=none
    sleep 0.3
done