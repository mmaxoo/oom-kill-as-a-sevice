#!/bin/bash

if [ -z "$1" ]; then
    echo "usage: $0 <target_pid>"
    exit 1
fi

TARGET=$1
OOM_PATH=oom_test_$RANDOM
CG=/sys/fs/cgroup/$OOM_PATH

if ! kill -0 "$TARGET" 2>/dev/null; then
    echo "PID $TARGET does not exist"
    exit 1
fi

mkdir $CG
echo 8M > $CG/memory.max
echo 0  > $CG/memory.swap.max
echo 1  > $CG/memory.oom.group

echo "Target PID: $TARGET"
echo $TARGET > $CG/cgroup.procs

./stress &
STRESS=$!
echo $STRESS > $CG/cgroup.procs 

echo "Target Killed!"