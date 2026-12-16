#!/bin/bash

kubectl create namespace app
kubectl -n app run backend --image=nginx --labels=role=backend
kubectl -n app run frontend --image=busybox:1.36 --labels=role=frontend --command -- sleep 3600
kubectl -n app run other --image=busybox:1.36 --labels=role=other --command -- sleep 3600
kubectl -n app wait --for=condition=Ready pod --all --timeout=120s

which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)
