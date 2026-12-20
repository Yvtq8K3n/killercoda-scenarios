#!/bin/bash

kubectl create namespace app
kubectl create namespace data
kubectl create namespace stranger

kubectl -n data run redis --image=registry.k8s.io/e2e-test-images/agnhost:2.39 --labels=app=redis --port=6379 -- netexec --http-port=6379
kubectl -n app run backend --image=busybox:1.36 --labels=role=backend --command -- sleep 3600
kubectl -n app run frontend --image=busybox:1.36 --labels=role=frontend --command -- sleep 3600
kubectl -n stranger run client --image=busybox:1.36 --command -- sleep 3600

for ns in app data stranger; do
  kubectl -n $ns wait --for=condition=Ready pod --all --timeout=180s
done

which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)
