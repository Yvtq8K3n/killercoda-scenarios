#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl get ns beta >/dev/null 2>&1 || fail "namespace beta not found"

enforce=$(kubectl get ns beta -o jsonpath='{.metadata.labels.pod-security\.kubernetes\.io/enforce}')
warn=$(kubectl get ns beta -o jsonpath='{.metadata.labels.pod-security\.kubernetes\.io/warn}')
[ "$enforce" = "baseline" ] || fail "enforce label must be baseline (found: '$enforce')"
[ "$warn" = "restricted" ] || fail "warn label must be restricted (found: '$warn')"

if kubectl -n beta run priv-check --image=nginx --dry-run=server \
  --overrides='{"spec":{"containers":[{"name":"priv-check","image":"nginx","securityContext":{"privileged":true}}]}}' >/dev/null 2>&1; then
  fail "a privileged Pod was admitted in beta, it must be rejected"
fi

kubectl -n beta run ok-check --image=nginx --dry-run=server >/dev/null 2>&1 \
  || fail "a plain nginx Pod must still be admitted in beta"

echo "Validation PASSED: enforce=baseline and warn=restricted."
