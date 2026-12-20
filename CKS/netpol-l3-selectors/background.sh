#!/bin/bash

kubectl create namespace app
kubectl create namespace prod
kubectl label namespace prod env=prod
kubectl create namespace stranger

kubectl apply -n app -f - <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: db
  labels:
    role: db
spec:
  containers:
  - name: c3306
    image: registry.k8s.io/e2e-test-images/agnhost:2.39
    args: ["netexec", "--http-port=3306", "--udp-port=5353"]
  - name: c9090
    image: registry.k8s.io/e2e-test-images/agnhost:2.39
    args: ["netexec", "--http-port=9090", "--udp-port=9091"]
EOF

kubectl -n app run backend --image=busybox:1.36 --labels=role=backend --command -- sleep 3600
kubectl -n app run other --image=busybox:1.36 --labels=role=other --command -- sleep 3600
kubectl -n prod run client --image=busybox:1.36 --command -- sleep 3600
kubectl -n stranger run client --image=busybox:1.36 --command -- sleep 3600

for ns in app prod stranger; do
  kubectl -n $ns wait --for=condition=Ready pod --all --timeout=180s
done

which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)
