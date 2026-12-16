#!/bin/bash

NS=team-a
fail() { echo "Validation FAILED: $1"; exit 1; }

key='shared.storageclass.storage.k8s.io/persistentvolumeclaims'
val=$(kubectl -n $NS get resourcequota -o json | jq -r --arg k "$key" '[.items[].spec.hard[$k]] | map(select(. != null)) | first // empty')
[ "$val" = "0" ] || fail "no ResourceQuota in $NS sets $key to \"0\" (found: '$val')"

mkpvc() {
  cat <<EOF | kubectl -n $NS create -f - 2>/tmp/q.err >/dev/null
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: $1
spec:
  storageClassName: $2
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 1Gi
EOF
}

if mkpvc quota-test-shared shared; then
  kubectl -n $NS delete pvc quota-test-shared >/dev/null 2>&1
  fail "a PVC with the shared class was created, it must be rejected"
fi
grep -q "exceeded quota" /tmp/q.err || fail "the shared PVC was rejected, but not by the quota"

mkpvc quota-test-own team-a-sc || fail "a PVC with the team-a-sc class was rejected"
kubectl -n $NS delete pvc quota-test-own >/dev/null 2>&1

echo "Validation PASSED: only the team-a class can be used."
