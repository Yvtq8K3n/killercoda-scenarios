
> <strong>Useful Resources</strong>: [Reserving a PersistentVolume](https://kubernetes.io/docs/concepts/storage/persistent-volumes/#reserving-a-persistentvolume)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

A PersistentVolume `iso-pv` (`1Gi`, class `manual`) exists, and namespaces `team-a` and `team-b` exist.

Ensure proper hardening of the PV:

* Bind `iso-pv` to the claim `data` in namespace `team-a` with `claimRef`

Then create a PVC named `data` (`1Gi`, class `manual`, `ReadWriteOnce`) in **both** namespaces.

Validate it:

* The PVC in `team-a` is `Bound`
* The PVC in `team-b` stays `Pending`
