#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

[ "$(kubectl -n shop get sa app-sa -o jsonpath='{.automountServiceAccountToken}')" = "false" ] || fail "the ServiceAccount app-sa must have automountServiceAccountToken: false"

vols=$(kubectl -n shop run sa-check --image=nginx --overrides='{"spec":{"serviceAccountName":"app-sa"}}' --dry-run=server -o json 2>/dev/null \
  | jq '[.spec.volumes[]? | select(.name | startswith("kube-api-access"))] | length')
[ "$vols" = "0" ] || fail "a new Pod using app-sa still gets a token volume"

echo "Validation PASSED: new Pods with app-sa get no token."
