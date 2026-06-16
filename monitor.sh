#!/bin/bash
LOG_DIR="/home/ubuntu/monitor/logs"
mkdir -p $LOG_DIR
LOG_FILE="$LOG_DIR/system_$(date +%Y%m%d).log"

echo "===== $(date) =====" >> $LOG_FILE
echo "UPTIME: $(uptime)" >> $LOG_FILE
echo "DISK USAGE:" >> $LOG_FILE
df -h >> $LOG_FILE
echo "MEMORY:" >> $LOG_FILE
free -m >> $LOG_FILE
echo "DOCKER CONTAINERS:" >> $LOG_FILE
docker ps >> $LOG_FILE 2>/dev/null || echo "Docker not running or no containers" >> $LOG_FILE
echo "===== END =====" >> $LOG_FILE

# Keep only last 7 days of logs
find $LOG_DIR -name "*.log" -mtime +7 -delete
