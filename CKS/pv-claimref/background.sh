#!/bin/bash

kubectl create namespace team-a
kubectl create namespace team-b

kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolume
metadata:
  name: iso-pv
spec:
  capacity:
    storage: 1Gi
  accessModes: ["ReadWriteOnce"]
  storageClassName: manual
  persistentVolumeReclaimPolicy: Retain
  hostPath:
    path: /mnt/iso-pv
    type: DirectoryOrCreate
EOF
