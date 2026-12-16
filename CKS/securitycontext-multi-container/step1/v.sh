#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl get deployment multi >/dev/null 2>&1 || fail "deployment multi not found"
names=$(kubectl get deployment multi -o jsonpath='{.spec.template.spec.containers[*].name}')
for n in app logger sidecar; do
  echo " $names " | grep -q " $n " || fail "container $n is missing (found: $names)"
done

nonroot=$(kubectl get deployment multi -o jsonpath='{.spec.template.spec.securityContext.runAsNonRoot}')
user=$(kubectl get deployment multi -o jsonpath='{.spec.template.spec.securityContext.runAsUser}')
[ "$nonroot" = "true" ] || fail "Pod level runAsNonRoot must be true"
[ "$user" = "1000" ] || fail "Pod level runAsUser must be 1000"

kubectl rollout status deployment/multi --timeout=90s >/dev/null 2>&1 || fail "deployment multi is not ready"

for c in app logger; do
  uid=$(kubectl exec deploy/multi -c $c -- id -u)
  [ "$uid" = "1000" ] || fail "container $c runs as uid $uid, expected 1000"
  cap=$(kubectl exec deploy/multi -c $c -- grep CapEff /proc/1/status | awk '{print $2}')
  [ "$cap" = "0000000000000000" ] || fail "container $c has capabilities (CapEff=$cap)"
done

uid=$(kubectl exec deploy/multi -c sidecar -- id -u)
[ "$uid" = "0" ] || fail "container sidecar runs as uid $uid, expected 0"
cap=$(kubectl exec deploy/multi -c sidecar -- grep CapEff /proc/1/status | awk '{print $2}')
[ "$cap" = "0000000000001000" ] || fail "sidecar CapEff is '$cap', expected 0000000000001000 (only NET_ADMIN)"

echo "Validation PASSED: non-root by default, sidecar is root with only NET_ADMIN."
