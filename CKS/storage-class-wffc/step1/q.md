
> <strong>Useful Resources</strong>: [Storage Classes](https://kubernetes.io/docs/concepts/storage/storage-classes/) , [Persistent Volumes](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

A PersistentVolume `team-a-pv` (`1Gi`, class `team-a-sc`) already exists.

Ensure proper hardening with a dedicated `StorageClass` `team-a-sc`:

* Provisioner `kubernetes.io/no-provisioner`
* `reclaimPolicy: Delete`, so no data is left behind
* `volumeBindingMode: WaitForFirstConsumer`

Then create a PVC `team-a-pvc` in namespace `team-a`:

* Class `team-a-sc`, `1Gi`, `ReadWriteOnce`

Validate it:

* The PVC stays `Pending`
* Save the output of `kubectl get pvc -n team-a` to `/root/pending.txt`
