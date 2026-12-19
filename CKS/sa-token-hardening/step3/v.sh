#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl -n shop get pod monitor >/dev/null 2>&1 || fail "pod monitor not found in shop"
[ "$(kubectl -n shop get pod monitor -o jsonpath='{.status.phase}')" = "Running" ] || fail "pod monitor is not Running"

kubectl -n shop exec monitor -- ls /var/run/secrets/kubernetes.io/serviceaccount >/dev/null 2>&1 || fail "monitor has no token directory"
if kubectl -n shop exec web -- ls /var/run/secrets/kubernetes.io/serviceaccount >/dev/null 2>&1; then
  fail "web has the token again"
fi

[ "$(kubectl -n shop get sa default -o jsonpath='{.automountServiceAccountToken}')" = "false" ] || fail "the default ServiceAccount of shop must still have automountServiceAccountToken: false"

echo "Validation PASSED: only monitor has the token."
