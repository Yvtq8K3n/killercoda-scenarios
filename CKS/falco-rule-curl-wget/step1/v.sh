#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }
N="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 node01"
SVC=falco-modern-bpf.service

$N true >/dev/null 2>&1 || fail "cannot reach node01 over ssh"
$N "systemctl is-active $SVC" 2>/dev/null | grep -qx active || fail "the Falco service is not running on node01 (check: journalctl -u $SVC)"

since=$($N "date '+%F %T'")
falco_log() { $N "journalctl -u $SVC --since '$since' --no-pager"; }

kubectl exec web -- curl -s -m 2 -o /dev/null http://127.0.0.1 >/dev/null 2>&1
sleep 5

alert=$(falco_log | grep -i 'warning' | grep -i 'web' | head -1)
[ -n "$alert" ] || fail "no WARNING alert mentioning the Pod web after running curl in it (is the rule loaded? journalctl -u $SVC)"
echo "$alert" | grep -q 'root' || fail "the alert does not show the user (user.name)"
echo "$alert" | grep -qi 'default' || fail "the alert does not show the namespace (k8s.ns.name)"

echo "Validation PASSED: curl inside a container raises your alert."
