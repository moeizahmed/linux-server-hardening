#!/usr/bin/env bash
# Read-only Ubuntu/Linux baseline audit. Does not modify the host.
set -u
section() { printf '\n=== %s ===\n' "$1"; }
section "OS RELEASE"
cat /etc/os-release 2>/dev/null || true
section "KERNEL"
uname -a
section "UPDATES (APT)"
if command -v apt-get >/dev/null 2>&1; then
  apt list --upgradable 2>/dev/null | head -n 30
else
  echo "APT not detected"
fi
section "SSH EFFECTIVE SETTINGS"
if command -v sshd >/dev/null 2>&1; then
  sudo sshd -T 2>/dev/null | grep -E '^(permitrootlogin|passwordauthentication|pubkeyauthentication|x11forwarding|maxauthtries) ' || true
else
  echo "sshd not found"
fi
section "FIREWALL"
if command -v ufw >/dev/null 2>&1; then sudo ufw status verbose || true
elif command -v firewall-cmd >/dev/null 2>&1; then sudo firewall-cmd --state || true
else echo "No UFW/firewalld command found"; fi
section "LISTENING SOCKETS"
if command -v ss >/dev/null 2>&1; then sudo ss -tulpen | head -n 40; fi
section "FAILED SYSTEMD UNITS"
if command -v systemctl >/dev/null 2>&1; then systemctl --failed --no-pager || true; fi
section "TIME SYNC"
timedatectl status 2>/dev/null || true
printf '\nAudit complete. Review findings; this script made no changes.\n'
