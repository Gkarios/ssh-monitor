#!/usr/bin/env bash
journalctl -u sshd --since "24 hours ago" -o cat |
grep -E '^Failed (password|publickey) ' |
awk '{for (i=1; i<=NF; i++) if ($i=="from") print $(i+1)}' |
sort |
uniq -c |
sort -r
