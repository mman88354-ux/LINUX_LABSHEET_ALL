#!/usr/bin/env bash
# Lab 07 Process Management
# Commands are supplied for study; review safety notes before running.

# Q1: Display current user's processes with ps.
# Explanation: Observe PID (process ID), TTY (terminal), STAT (state) and COMMAND.
ps -u "$USER"

# Q2: Display all processes and identify PID, user and command.
# Explanation: Shows all processes with the requested fields.
ps -e -o pid,user,stat,comm

# Q3: Display detailed process listing and CPU/memory fields.
# Explanation: %CPU and %MEM show CPU and memory percentages; PID identifies each process.
ps aux

# Q4: Display process hierarchy.
# Explanation: The tree indentation shows parent-child relationships; PPID is the parent process ID.
ps -ef --forest

# Q5: Start top and observe resources.
# Explanation: Press q to quit. The header summarizes load, CPU, memory and swap; rows show processes.
top

# Q6: Identify a high CPU/memory process.
# Explanation: Sort by CPU with Shift+P or memory with Shift+M; record the PID of a process you own or a safe test process.
top

# Q7: Start htop.
# Explanation: Use F10 or q to quit. If unavailable, install htop using your distribution's package manager.
htop

# Q8: Run a foreground long-running command and stop it.
# Explanation: Ctrl+C sends an interrupt (SIGINT) to the foreground command.
sleep 300
# Press Ctrl+C

# Q9: Start a background command and display its job.
# Explanation: & starts the command in the background; $! prints its PID; jobs shows shell jobs.
sleep 300 &
echo $!
jobs

# Q10: List current shell jobs.
# Explanation: Displays jobs started by the current shell; it does not list every system process.
jobs

# Q11: Bring a background job to foreground and stop it.
# Explanation: Use the job number shown by jobs; %1 is only an example.
sleep 300 &
jobs
fg %1
# Press Ctrl+C

# Q12: Suspend foreground process with Ctrl+Z.
# Explanation: Ctrl+Z suspends the foreground job (usually SIGTSTP); jobs shows it as Stopped.
sleep 300
# Press Ctrl+Z
jobs

# Q13: Resume stopped job in background.
# Explanation: Replace %1 with the actual job number. bg resumes the stopped job in the background.
bg %1
jobs

# Q14: Display job number and PID.
# Explanation: The output includes job number, state and process ID.
jobs -l

# Q15: Terminate a selected test process with kill.
# Explanation: kill sends SIGTERM by default. If ps shows no process, it has ended; a zombie may briefly remain until reaped.
sleep 300 &
pid=$!
kill "$pid"
sleep 1
ps -p "$pid"

# Q16: Use SIGTERM and explain why it is preferred.
# Explanation: SIGTERM asks the process to exit cleanly and release resources. It is preferred before SIGKILL.
sleep 300 &
pid=$!
kill -TERM "$pid"
ps -p "$pid"

# Q17: Use SIGKILL only for an unresponsive test process.
# Explanation: SIGKILL cannot be caught or handled. Use only on a process you own and only when normal termination fails.
sleep 300 &
pid=$!
kill -KILL "$pid"
ps -p "$pid"

# Q18: Terminate a test process by name with pkill.
# Explanation: Caution: pkill -x sleep may terminate every process with that exact name that you are permitted to signal. Prefer a unique test command/name when possible.
sleep 300 &
pkill -x sleep
pgrep -a sleep

# Q19: Manage multiple test processes safely.
# Explanation: Track the PIDs you created; do not kill system or other users' processes.
sleep 300 & p1=$!
sleep 400 & p2=$!
ps -p "$p1","$p2" -o pid,stat,comm
kill -TERM "$p1" "$p2"
wait "$p1" "$p2" 2>/dev/null

# Q20: Complete process workflow.
# Explanation: Foreground/background, suspend/resume and termination can be practiced using the earlier questions. Verify that all lab-created processes are cleaned up.
sleep 300 &
pid=$!
jobs -l
ps -p "$pid" -o pid,ppid,stat,comm
kill -TERM "$pid"
wait "$pid" 2>/dev/null
jobs
