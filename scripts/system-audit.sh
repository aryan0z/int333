#!/usr/bin/env bash
set -euo pipefail

echo "===== System audit: $(hostname) ====="
echo
echo "[OS]"
if [[ -r /etc/os-release ]]; then
  . /etc/os-release
  printf '%s %s\n' "${NAME:-Unknown}" "${VERSION:-}"
fi

echo
echo "[Kernel]"
uname -r

echo
echo "[Uptime]"
uptime

echo
echo "[Disk]"
df -h /

echo
echo "[Listening TCP sockets]"
if command -v ss >/dev/null 2>&1; then
  ss -lnt
else
  echo "ss command not found"
fi

echo
echo "[SSH service]"
systemctl is-active ssh 2>/dev/null || systemctl is-active sshd 2>/dev/null || true

echo
echo "[Firewall status]"
if command -v ufw >/dev/null 2>&1; then
  sudo ufw status || true
elif command -v firewall-cmd >/dev/null 2>&1; then
  sudo firewall-cmd --state || true
else
  echo "No supported firewall CLI detected"
fi
