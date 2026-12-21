#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }
N="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 node01"
SVC=falco-modern-bpf.service

$N true >/dev/null 2>&1 || fail "cannot reach node01 over ssh"
$N "systemctl is-active $SVC" 2>/dev/null | grep -qx active || fail "the Falco service is not running on node01 (check: journalctl -u $SVC)"

since=$($N "date '+%F %T'")
falco_log() { $N "journalctl -u $SVC --since '$since' --no-pager"; }

kubectl exec web -- cat /etc/shadow >/dev/null 2>&1
sleep 5

falco_log | grep -qi 'shadow' || fail "Falco runs, but no alert about /etc/shadow was raised after reading it in web"

echo "Validation PASSED: Falco is running and alerts again."
