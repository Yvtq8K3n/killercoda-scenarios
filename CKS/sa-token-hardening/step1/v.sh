#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl -n shop get pod web >/dev/null 2>&1 || fail "pod web not found in shop"
[ "$(kubectl -n shop get pod web -o jsonpath='{.status.phase}')" = "Running" ] || fail "pod web is not Running"
[ "$(kubectl -n shop get pod web -o jsonpath='{.spec.serviceAccountName}')" = "app-sa" ] || fail "pod web must keep using the ServiceAccount app-sa"

old=$(cat /root/.web-uid 2>/dev/null)
[ "$(kubectl -n shop get pod web -o jsonpath='{.metadata.uid}')" != "$old" ] || fail "pod web is still the original one, it must be recreated"

if kubectl -n shop exec web -- ls /var/run/secrets/kubernetes.io/serviceaccount >/dev/null 2>&1; then
  fail "the token directory is still mounted in web"
fi

echo "Validation PASSED: web no longer has the token."
