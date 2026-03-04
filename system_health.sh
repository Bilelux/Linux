#!/bin/bash

LOGFILE="system_health.log"
DATE=$(date)

echo "=============================" | tee -a $LOGFILE
echo "System Health Report - $DATE" | tee -a $LOGFILE
echo "=============================" | tee -a $LOGFILE

echo "" | tee -a $LOGFILE
echo  "$DATE System Information" | tee -a $LOGFILE
echo "Hostname: $(hostname)" | tee -a $LOGFILE
echo "Kernel Version: $(uname -r)" | tee -a $LOGFILE
echo "OS Version:" | tee -a $LOGFILE
lsb_release -a | tee -a $LOGFILE
echo "Uptime: $(uptime -p)" | tee -a $LOGFILE

echo "" | tee -a $LOGFILE
echo "$DATE Top CPU Processes:" | tee -a $LOGFILE
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head | tee -a $LOGFILE

echo "" | tee -a $LOGFILE
echo "$DATE Memory Usage:" | tee -a $LOGFILE
free -h | tee -a $LOGFILE


echo "" | tee -a $LOGFILE
echo "$DATE Disk Usage:" | tee -a $LOGFILE
df -h | tee -a $LOGFILE



echo "" | tee -a $LOGFILE
echo "$DATE Network Information:" | tee -a $LOGFILE
ip a | tee -a $LOGFILE


echo "" | tee -a $LOGFILE
echo "$DATE Network Connectivity Test:" | tee -a $LOGFILE

ping -c 2 google.com > /dev/null

if [ $? -eq 0 ]; then
  echo "Internet connection: OK" | tee -a $LOGFILE
else
  echo "Internet connection: FAILED" | tee -a $LOGFILE
fi


echo "" | tee -a $LOGFILE
echo "$DATE Services Status:" | tee -a $LOGFILE

systemctl is-active ssh | tee -a $LOGFILE
systemctl is-active apache2 | tee -a $LOGFILE





