#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl get pod cap-pod >/dev/null 2>&1 || fail "pod cap-pod not found"
phase=$(kubectl get pod cap-pod -o jsonpath='{.status.phase}')
[ "$phase" = "Running" ] || fail "pod cap-pod is not Running (phase=$phase)"

drop=$(kubectl get pod cap-pod -o jsonpath='{.spec.containers[0].securityContext.capabilities.drop[*]}')
add=$(kubectl get pod cap-pod -o jsonpath='{.spec.containers[0].securityContext.capabilities.add[*]}')
[ "$drop" = "ALL" ] || fail "capabilities.drop must be [ALL] (found: '$drop')"
[ "$add" = "NET_BIND_SERVICE" ] || fail "capabilities.add must be only [NET_BIND_SERVICE] (found: '$add')"

cap=$(kubectl exec cap-pod -- grep CapEff /proc/1/status | awk '{print $2}')
[ "$cap" = "0000000000000400" ] || fail "CapEff is '$cap', expected 0000000000000400 (only NET_BIND_SERVICE)"

kubectl exec cap-pod -- chown 1:1 /tmp >/dev/null 2>&1 && fail "chown worked, CHOWN should have been dropped"
kubectl exec cap-pod -- date -s "2030-01-01 00:00:00" >/dev/null 2>&1 && fail "date -s worked, SYS_TIME should have been dropped"

echo "Validation PASSED: only NET_BIND_SERVICE is left."
