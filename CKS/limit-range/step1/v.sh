#!/bin/bash

NS=team-a
fail() { echo "Validation FAILED: $1"; exit 1; }

# 1. defaults are injected into a Pod with no resources
res=$(kubectl -n $NS run lr-nores --image=busybox:1.36 --dry-run=server -o json 2>/dev/null \
  | jq -r '.spec.containers[0].resources | "\(.limits.cpu)/\(.limits.memory)/\(.requests.cpu)/\(.requests.memory)"')
[ "$res" = "500m/256Mi/100m/128Mi" ] || fail "a Pod with no resources got '$res', expected 500m/256Mi/100m/128Mi (limits cpu/mem, requests cpu/mem)"

pod_with() {
  kubectl -n $NS run lr-test --image=busybox:1.36 --dry-run=server \
    --overrides="{\"spec\":{\"containers\":[{\"name\":\"lr-test\",\"image\":\"busybox:1.36\",\"resources\":{\"requests\":{\"cpu\":\"$1\",\"memory\":\"$2\"},\"limits\":{\"cpu\":\"$3\",\"memory\":\"$4\"}}}]}}" >/dev/null 2>&1
}

# 2. below min and above max are rejected, a valid one is admitted
pod_with 100m 128Mi 500m 256Mi || fail "a Pod inside the limits was rejected"
pod_with 10m 128Mi 500m 256Mi && fail "a Pod below the min cpu was admitted"
pod_with 100m 128Mi 2 256Mi && fail "a Pod above the max container cpu was admitted"
pod_with 100m 128Mi 500m 1Gi && fail "a Pod above the max container memory was admitted"

# 3. PVC min / max
pvc_with() {
  cat <<EOF | kubectl -n $NS create --dry-run=server -f - >/dev/null 2>&1
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: lr-pvc
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: $1
EOF
}
pvc_with 2Gi || fail "a 2Gi PVC was rejected, it is inside the range"
pvc_with 10Gi && fail "a 10Gi PVC was admitted, above the max"
pvc_with 500Mi && fail "a 500Mi PVC was admitted, below the min"

echo "Validation PASSED: the LimitRange defaults and limits are enforced."
