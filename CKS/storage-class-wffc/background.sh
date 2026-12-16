#!/bin/bash

kubectl create namespace team-a

kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolume
metadata:
  name: team-a-pv
spec:
  capacity:
    storage: 1Gi
  accessModes: ["ReadWriteOnce"]
  storageClassName: team-a-sc
  hostPath:
    path: /mnt/team-a-pv
    type: DirectoryOrCreate
EOF
