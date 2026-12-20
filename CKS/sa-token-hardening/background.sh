#!/bin/bash

kubectl create namespace shop

kubectl -n shop run web --image=nginx
kubectl -n shop run api --image=nginx
kubectl -n shop run cache --image=nginx
kubectl -n shop wait --for=condition=Ready pod --all --timeout=180s
kubectl -n shop get pod web -o jsonpath='{.metadata.uid}' > /root/.web-uid

which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)
