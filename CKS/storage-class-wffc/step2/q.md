
> <strong>Useful Resources</strong>: [Storage Classes](https://kubernetes.io/docs/concepts/storage/storage-classes/) , [Persistent Volumes](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)

<br>

Now bind it:

* Create a Pod `team-a-pod` in `team-a` (image `nginx`) that mounts the PVC `team-a-pvc` at `/data`

Validate it:

* The PVC becomes `Bound` once the Pod is scheduled
* Save the output of `kubectl get pvc -n team-a` to `/root/bound.txt`
