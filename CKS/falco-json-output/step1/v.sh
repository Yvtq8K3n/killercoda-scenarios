#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }
N="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 node01"
SVC=falco-modern-bpf.service

$N true >/dev/null 2>&1 || fail "cannot reach node01 over ssh"
$N "systemctl is-active $SVC" 2>/dev/null | grep -qx active || fail "the Falco service is not running on node01 (check: journalctl -u $SVC)"

since=$($N "date '+%F %T'")
falco_log() { $N "journalctl -u $SVC --since '$since' --no-pager"; }
which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)

# two different default rules: read a sensitive file, write below /etc
kubectl exec web -- cat /etc/shadow >/dev/null 2>&1
kubectl exec web -- touch /etc/falco-test >/dev/null 2>&1
sleep 6

$N "cat /var/log/falco.json" > /tmp/falco-check.json 2>/dev/null
[ -s /tmp/falco-check.json ] || fail "/var/log/falco.json on node01 is missing or empty (file_output enabled? Falco restarted?)"

jq -e . /tmp/falco-check.json >/dev/null 2>&1 || fail "/var/log/falco.json is not JSON (is json_output: true set?)"
rules=$(jq -r '.rule' /tmp/falco-check.json 2>/dev/null | sort -u | wc -l)
[ "$rules" -ge 2 ] || fail "expected alerts from two different rules in the file, found $rules"

echo "Validation PASSED: alerts are written as JSON to /var/log/falco.json."
