#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

ns=$(kubectl get pv iso-pv -o jsonpath='{.spec.claimRef.namespace}' 2>/dev/null)
name=$(kubectl get pv iso-pv -o jsonpath='{.spec.claimRef.name}' 2>/dev/null)
[ "$ns" = "team-a" ] || fail "iso-pv claimRef namespace must be team-a (found: '$ns')"
[ "$name" = "data" ] || fail "iso-pv claimRef name must be data (found: '$name')"

[ "$(kubectl -n team-a get pvc data -o jsonpath='{.status.phase}' 2>/dev/null)" = "Bound" ] || fail "the PVC data in team-a is not Bound"
[ "$(kubectl -n team-b get pvc data -o jsonpath='{.status.phase}' 2>/dev/null)" = "Pending" ] || fail "the PVC data in team-b must exist and stay Pending"

echo "Validation PASSED: the PV is reserved for team-a."
