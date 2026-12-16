#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl get pod no-token >/dev/null 2>&1 || fail "pod no-token not found"
[ "$(kubectl get pod no-token -o jsonpath='{.status.phase}')" = "Running" ] || fail "pod no-token is not Running"

podflag=$(kubectl get pod no-token -o jsonpath='{.spec.automountServiceAccountToken}')
sa=$(kubectl get pod no-token -o jsonpath='{.spec.serviceAccountName}')
saflag=$(kubectl get sa "$sa" -o jsonpath='{.automountServiceAccountToken}' 2>/dev/null)
[ "$podflag" = "false" ] || [ "$saflag" = "false" ] || fail "automountServiceAccountToken is not false on the Pod or its ServiceAccount"

if kubectl exec no-token -- ls /var/run/secrets/kubernetes.io/serviceaccount >/dev/null 2>&1; then
  fail "the token directory is still mounted in the Pod"
fi

echo "Validation PASSED: no ServiceAccount token inside the Pod."
