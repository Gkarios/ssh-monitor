#!/usr/bin/env bash

# Configuration
SINCE="24 hours ago"

# Collection and processing
ip_list=$(journalctl -u sshd --since "$SINCE" -o cat |
    grep -E '^Failed (password|publickey) ' |
    awk '{for (i=1; i<=NF; i++) if ($i=="from") print $(i+1)}' |
    sort |
    uniq -c |
    sort -nr)

# Handle empty results
if [[ -z "$ip_list" ]]; then
    echo "No failed SSH attempts found."
    exit 0
fi

# Statistics
attempts=$(awk '{sum += $1} END {print sum}' <<< "$ip_list")
unique_ips=$(echo "$ip_list" | wc -l)

# Report
echo "SSH FAILED LOGIN REPORT"
echo "-----------------------"
echo "Total attempts: $attempts"
echo "Unique source IPs: $unique_ips"
echo
echo "ATTEMPTS  SOURCE IP"
echo "$ip_list"

