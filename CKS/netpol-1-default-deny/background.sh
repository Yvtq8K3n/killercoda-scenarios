#!/bin/bash

kubectl create namespace app-finance
kubectl create namespace app-commerce
kubectl create namespace data
kubectl label namespace app-finance app-commerce type=app

kubectl -n data run redis --image=registry.k8s.io/e2e-test-images/agnhost:2.39 --labels=app=redis --port=6379 -- netexec --http-port=6379
kubectl -n app-finance run finance --image=busybox:1.36 --labels=app=finance --command -- sleep 3600
kubectl -n app-commerce run commerce --image=nginx --labels=app=commerce

for ns in app-finance app-commerce data; do
  kubectl -n $ns wait --for=condition=Ready pod --all --timeout=180s
done

which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)
