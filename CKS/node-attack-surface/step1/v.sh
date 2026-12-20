#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }
N="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 node01"

$N true >/dev/null 2>&1 || fail "cannot reach node01 over ssh"

if $N "dpkg -l apache2 2>/dev/null | grep -q '^ii'"; then
  fail "apache2 is still installed on node01"
fi
$N "systemctl is-enabled apache2 2>/dev/null" | grep -q '^enabled' && fail "the apache2 service is still enabled"
$N "systemctl is-active apache2 2>/dev/null" | grep -qx 'active' && fail "the apache2 service is still running"
$N "pgrep -x apache2" >/dev/null 2>&1 && fail "an apache2 process is still running"

for mod in sctp dccp; do
  $N "grep -Eq '^[[:space:]]*blacklist[[:space:]]+$mod([[:space:]]|\$)' /etc/modprobe.d/blacklist.conf" \
    || fail "$mod is not blacklisted in /etc/modprobe.d/blacklist.conf"
done

if $N "ss -ltn | awk '{print \$4}' | grep -Eq ':8080\$'"; then
  fail "something is still listening on port 8080 (killing it is not enough, it comes back: find what starts it)"
fi
$N "systemctl is-enabled legacy-web 2>/dev/null" | grep -q '^enabled' \
  && fail "port 8080 is closed now, but the service that opens it is still enabled and would come back after a reboot"

echo "Validation PASSED: node01 has a smaller attack surface."
