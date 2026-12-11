<<<<<<< Updated upstream
This is the shortest script for the system health which includes
Hostname
Load of Cores
Memory
Disk Usage
Failed + success services
Top five CPU processes


=======

## Overview

This repository contains scripts for Linux.


## Project

| Day | Script | Status |
--------------------------------------------------------------------
| D1 | System Health Check | Completed |
| D2 | Log Rotation and Cleanup | Completed |
| D3 | Service Watchdog | Completed |
| D4 | Automated Watchdog Termination | Completed |

---

## Day 1 - System Health Check (Script 1)

### Description

Script that generates a system health report.

### Features

- Hostname and system uptime
- CPU load averages (1, 5, and 15 minutes)
- Available CPU cores
- RAM and swap memory usage
- Disk usage
- Running services
- Failed services
- Top five CPU-consuming processes

### How It Works

The script collects system information using commands
such as hostname, uptime, free, df, systemctl, and ps.


---

## Day 2 - Log Rotation and Cleanup (Script 2)

### Description

Bash script that runs log rotation and removes
archived logs and temporary files

### Features

- Display disk usage before cleanup
- Execute logrotate using the existing configuration
- Remove old archived log files
- Display deleted files
- Display disk usage after cleanup
- Display current memory usage

### How It Works

First, the script checks the current disk usage using df -h.

It then executes logrotate to manage existing logs
according to the retention policy.

The find command identifies and removes expired archived
logs and temporary files while displaying their filenames.

Finally, the script displays disk and memory usage.

---

## Day 3 - Service Watchdog (Script 3)

### Description

This script monitors service watchdog continuously and takes action when a particular condition is met.

### Features

- Check the services every second
- Monitor multiple services
- Detect running services
- Automatically stop unwanted services
- Prints message when the service is stopped

### How It Works

The script uses an infinite 'while loop' keep running continuously.

'For loop' goes through each service in the list

The systemctl is-active command checks whether a service
is running.

If the service is running, 'systemctl stop' is executed
to stop it, followed by a message.

The script waits for one second and repeats from step 2




---

## Day 4 - Automated Watchdog Termination (Script 4)

### Description

A script that starts the service watchdog in the
background and terminates it after five seconds.

### Features

- Stops the watchdog after 5 seconds
- Stops it automatically using 'timeout'
- Prints the message after process termination
- You change the duration accordingly

### How It Works

The script starts the Day 3 watchdog in the background
using the (&) operator.

It captures the background process ID using $! and
stores it in a variable.

After waiting for five seconds using sleep, the script
sends a termination signal to the watchdog using kill.


>>>>>>> Stashed changes
