#!/bin/bash

echo "===== SYSTEM INFO ====="
whoami
id
uname -a

echo "===== SUID FILES ====="
find / -perm -4000 2>/dev/null

echo "===== WRITABLE FILES ====="
find / -writable 2>/dev/null | head

echo "===== SUDO PERMISSIONS ====="
sudo -l

echo "===== CRON JOBS ====="
ls -la /etc/cron*
crontab -l 2>/dev/null

echo "===== SERVICES ====="
systemctl list-units --type=service --state=running

echo "===== KERNEL ====="
uname -r
