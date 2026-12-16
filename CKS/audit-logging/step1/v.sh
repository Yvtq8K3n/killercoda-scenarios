#!/bin/bash

M=/etc/kubernetes/manifests/kube-apiserver.yaml
P=/etc/kubernetes/audit-policy.yaml
L=/var/log/kubernetes/audit/audit.log
fail() { echo "Validation FAILED: $1"; exit 1; }

[ -f "$P" ] || fail "policy file $P not found"
grep -q -- "--audit-policy-file=$P" "$M" || fail "--audit-policy-file=$P is not set on the kube-apiserver"
grep -q -- "--audit-log-path=$L" "$M" || fail "--audit-log-path=$L is not set on the kube-apiserver"
grep -q -- "--audit-log-maxbackup=3" "$M" || fail "--audit-log-maxbackup=3 is not set"

for i in $(seq 1 30); do
  kubectl get nodes >/dev/null 2>&1 && break
  sleep 4
done
kubectl get nodes >/dev/null 2>&1 || fail "the API server is not answering (check the volumes/mounts and the policy file)"

[ -f "$L" ] || fail "log file $L was not created (is the log directory mounted?)"

probe="audit-probe-$RANDOM"
kubectl create namespace "$probe" >/dev/null 2>&1
sleep 3

grep -q "$probe" "$L" || fail "no audit event found for a newly created namespace"
grep -q '"level":"Metadata"' "$L" || fail "no event logged at level Metadata"
grep -q '"stage":"RequestReceived"' "$L" && fail "the RequestReceived stage is being logged"
grep -Eq '"requestURI":"/(healthz|livez|readyz)' "$L" && fail "health check URLs are being logged"

kubectl delete namespace "$probe" >/dev/null 2>&1
echo "Validation PASSED: audit logging is enabled and filtered correctly."
