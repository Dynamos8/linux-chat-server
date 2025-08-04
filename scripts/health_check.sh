#!/bin/bash

# health_checl.sh - Monitors the IRC Docker container and restarts it if stopped

CONTAINER_NAME="ircd"
LOG_FILE="/var/log/irc_health/log"

echo "[$(date)] Health check started..." | sudo tee -a $LOG_FILE

# Check if container is running 
if docker ps --format '{{.Names}}' | grep -q "^$CONTAINER_NAME$"; then
	echo "[$(date)] Container
'CONTAINER_NAME' is running." | sudo tee -a $LOG_FILE
else
	echo "$(date)] ALERT: container $CONTAINER_NAME" is NOT running!" | sudo tee -a $LOG_FILE
	echo "[$(date)] Attempting to restart container..." | sudo tee -a $LOG_FILE
	docker start $CONTAINER_NAME
	if [$? -eq 0]; then
		echo "[$(date)] Successfully restarted '$CONTAINER_NAME' ." | sudo tee -a $LOG_FILE
	else
		echo "[$(date)] Successfully restart '[$(date)] ERROR: Failed to restart '$CONTAINER_NAME'." | sudo tee -a $LOG_FILE
	fi
fi

*/5 * * * * /home/DADIE/myproject/scripts/health_check.sh
