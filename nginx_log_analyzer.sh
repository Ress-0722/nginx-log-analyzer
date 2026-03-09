#!/bin/bash

# Check if log file is provided
if [ -z "$1" ]; then
    echo "Usage: ./nginx_log_analyzer.sh <nginx_log_file>"
    exit 1
fi

LOG_FILE=$1

# Check if file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File not found!"
    exit 1
fi

echo "========== Nginx Log Analysis =========="
echo ""

# Total Requests
echo "Total Requests:"
wc -l < $LOG_FILE
echo ""

# Top 5 IP addresses with most requests
echo "Top 5 IP Addresses:"
awk '{print $1}' $LOG_FILE | sort | uniq -c | sort -nr | head -5
echo ""

# Top 5 Requested Paths
echo "Top 5 Requested Paths:"
awk '{print $7}' $LOG_FILE | sort | uniq -c | sort -nr | head -5
echo ""

# Top 5 Response Status Codes
echo "Top 5 Status Codes:"
awk '{print $9}' $LOG_FILE | sort | uniq -c | sort -nr | head -5
echo ""

# Top 5 User Agents
echo "Top 5 User Agents:"
awk -F\" '{print $6}' $LOG_FILE | sort | uniq -c | sort -nr | head -5
echo ""

# Requests per HTTP Method
echo "Requests by HTTP Method:"
awk -F\" '{print $2}' $LOG_FILE | awk '{print $1}' | sort | uniq -c | sort -nr
echo ""

echo "========== Analysis Complete =========="
