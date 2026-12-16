#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

claim=$(kubectl -n team-a get pod team-a-pod -o jsonpath='{.spec.volumes[*].persistentVolumeClaim.claimName}' 2>/dev/null)
[ "$claim" = "team-a-pvc" ] || fail "pod team-a-pod must mount the PVC team-a-pvc (found: '$claim')"
[ "$(kubectl -n team-a get pvc team-a-pvc -o jsonpath='{.status.phase}')" = "Bound" ] || fail "the PVC is not Bound yet"
grep -q "Bound" /root/bound.txt 2>/dev/null || fail "/root/bound.txt must contain the PVC status (Bound)"

echo "Validation PASSED: the PVC bound when the Pod mounted it."
