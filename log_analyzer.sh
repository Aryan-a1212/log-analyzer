#!/bin/bash

LOG_DIR="./logs"
REPORT_DIR="./reports"
ARCHIVE_DIR="./archive"

DATE=$(date +"%Y-%m-%d")
LOG_FILE="$LOG_DIR/server.log"
REPORT_FILE="$REPORT_DIR/report_$DATE.txt"

# Check if log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file does not exist!"
    exit 1
fi

echo "=====================================" > $REPORT_FILE
echo " Log Analysis Report - $DATE" >> $REPORT_FILE
echo "=====================================" >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "1. ERROR and CRITICAL Logs (with line numbers)" >> $REPORT_FILE
echo "-------------------------------------" >> $REPORT_FILE
grep -nE "ERROR|CRITICAL" $LOG_FILE >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "2. Total ERROR Count:" >> $REPORT_FILE
grep -c "ERROR" $LOG_FILE >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "3. Total CRITICAL Count:" >> $REPORT_FILE
grep -c "CRITICAL" $LOG_FILE >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "4. Top 5 Recurring Errors:" >> $REPORT_FILE
grep -E "ERROR|CRITICAL" $LOG_FILE | \
sed 's/^[^ ]* //' | \
sort | uniq -c | sort -nr | head -5 >> $REPORT_FILE

# Archive log file
cp $LOG_FILE $ARCHIVE_DIR/server_$DATE.log
> $LOG_FILE

echo "Report Generated Successfully!"

