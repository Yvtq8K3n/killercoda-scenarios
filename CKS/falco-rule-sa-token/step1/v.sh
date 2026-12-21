#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }
N="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 node01"
SVC=falco-modern-bpf.service

$N true >/dev/null 2>&1 || fail "cannot reach node01 over ssh"
$N "systemctl is-active $SVC" 2>/dev/null | grep -qx active || fail "the Falco service is not running on node01 (check: journalctl -u $SVC)"

since=$($N "date '+%F %T'")
falco_log() { $N "journalctl -u $SVC --since '$since' --no-pager"; }

kubectl exec web -- cat /var/run/secrets/kubernetes.io/serviceaccount/token >/dev/null 2>&1
sleep 5

alert=$(falco_log | grep -i 'critical' | head -1)
[ -n "$alert" ] || fail "no CRITICAL alert after reading the token (is the rule loaded? journalctl -u $SVC)"
echo "$alert" | grep -qi 'web\|serviceaccount\|token' || fail "a CRITICAL alert exists but it does not look like yours (it should mention the Pod or the token)"

echo "Validation PASSED: reading the ServiceAccount token raises your alert."
