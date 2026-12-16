#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl get sc team-a-sc >/dev/null 2>&1 || fail "StorageClass team-a-sc not found"
[ "$(kubectl get sc team-a-sc -o jsonpath='{.provisioner}')" = "kubernetes.io/no-provisioner" ] || fail "provisioner must be kubernetes.io/no-provisioner"
[ "$(kubectl get sc team-a-sc -o jsonpath='{.reclaimPolicy}')" = "Delete" ] || fail "reclaimPolicy must be Delete"
[ "$(kubectl get sc team-a-sc -o jsonpath='{.volumeBindingMode}')" = "WaitForFirstConsumer" ] || fail "volumeBindingMode must be WaitForFirstConsumer"

kubectl -n team-a get pvc team-a-pvc >/dev/null 2>&1 || fail "PVC team-a-pvc not found in team-a"
[ "$(kubectl -n team-a get pvc team-a-pvc -o jsonpath='{.spec.storageClassName}')" = "team-a-sc" ] || fail "the PVC must use the class team-a-sc"
[ "$(kubectl -n team-a get pvc team-a-pvc -o jsonpath='{.status.phase}')" = "Pending" ] || fail "the PVC should be Pending until a Pod uses it"

grep -q "Pending" /root/pending.txt 2>/dev/null || fail "/root/pending.txt must contain the PVC status (Pending)"

echo "Validation PASSED: the PVC waits for a consumer."
