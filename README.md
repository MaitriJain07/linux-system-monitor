# Linux System Monitor

A Bash script that automatically logs system metrics for monitoring and troubleshooting.

## Features
- Logs uptime, disk usage, memory, and Docker container status
- Scheduled to run every hour using Cron
- Log rotation (retains last 7 days of logs)

## Usage
1. Clone this repo
2. Run `chmod +x monitor.sh`
3. Run `./monitor.sh` to test
4. Add to cron: `0 * * * * /path/to/monitor.sh`

## Logs
Logs are saved to `logs/system_YYYYMMDD.log`

## Live Deployment
This script is running on my AWS EC2 instance, monitoring the live server every hour.
