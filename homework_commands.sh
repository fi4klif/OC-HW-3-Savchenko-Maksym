#!/bin/bash

echo "====== TASK 1: Overview of Active Processes ======"
echo ""
echo "1. List all processes using ps:"
echo "Command: ps aux"
ps aux | head -25
echo ""
echo "2. Finding process with highest memory usage:"
echo "Command: ps aux --sort=-%mem"
ps aux --sort=-%mem | head -5
echo ""
echo "3. Current shell PID:"
echo "Command: echo \$\$"
echo $$
echo ""

echo "====== TASK 2: Background Work and Process Management ======"
echo ""
echo "2.1 Starting sleep 1000 in background..."
echo "Command: sleep 1000 &"
sleep 1000 &
SLEEP_PID=$!
echo "[1] $SLEEP_PID"
echo ""
echo "2.2 Checking background jobs:"
echo "Command: jobs -l"
sleep 0.5
jobs -l
echo ""
echo "2.3 Bringing process to foreground and terminating:"
echo "Command: kill $SLEEP_PID"
kill $SLEEP_PID 2>/dev/null
sleep 0.5
echo "Process terminated."
echo ""
echo "2.4 Using nohup to run command that survives terminal close:"
echo "Command: nohup sleep 3000 > /tmp/nohup.out 2>&1 &"
nohup sleep 3000 > /tmp/nohup.out 2>&1 &
echo "Background process started with nohup."
sleep 0.5
echo ""

echo "====== TASK 3: Priorities and Limits ======"
echo ""
echo "3.1 Running command with increased nice value (lower priority):"
echo "Command: nice -n 19 sleep 100 &"
nice -n 19 sleep 100 &
NICE_PID=$!
echo "Process started with PID: $NICE_PID"
echo "Process details:"
ps -o pid,nice,comm -p $NICE_PID
echo ""
echo "3.2 Changing priority of running process:"
echo "Command: renice -n 10 -p $NICE_PID"
renice -n 10 -p $NICE_PID
echo "New priority for process:"
ps -o pid,nice,comm -p $NICE_PID
echo ""
echo "3.3 Current resource limits for user:"
echo "Command: ulimit -a"
ulimit -a
echo ""
echo "Cleaning up background processes..."
kill $NICE_PID 2>/dev/null
kill %1 2>/dev/null
echo ""

echo "====== TASK 4: Resource Monitoring ======"
echo ""
echo "4.1 Disk space usage:"
echo "Command: df -h"
df -h
echo ""
echo "4.2 Memory usage:"
echo "Command: free -h"
free -h
echo ""
echo "====== END OF HOMEWORK ======"
