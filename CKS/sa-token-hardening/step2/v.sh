#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

[ "$(kubectl -n shop get sa default -o jsonpath='{.automountServiceAccountToken}')" = "false" ] || fail "the default ServiceAccount of shop must have automountServiceAccountToken: false"

vols=$(kubectl -n shop run sa-check --image=nginx --dry-run=server -o json 2>/dev/null \
  | jq '[.spec.volumes[]? | select(.name | startswith("kube-api-access"))] | length')
[ "$vols" = "0" ] || fail "a new Pod in shop still gets a token volume"

echo "Validation PASSED: new Pods in shop get no token."
