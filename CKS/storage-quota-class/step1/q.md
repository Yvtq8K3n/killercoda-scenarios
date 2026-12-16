
> <strong>Useful Resources</strong>: [Resource Quotas - storage](https://kubernetes.io/docs/concepts/policy/resource-quotas/#storage-resource-quota)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Namespace `team-a` has two StorageClasses available: `shared` and `team-a-sc`.

Ensure proper hardening so `team-a` can only use its own class:

* Add a `ResourceQuota` in `team-a` that sets `persistentvolumeclaims` to `"0"` for the `shared` class

Validate it:

* A PVC requesting the `shared` class is rejected
* A PVC requesting the `team-a-sc` class is still created

Note: The quota key looks like `<class>.storageclass.storage.k8s.io/persistentvolumeclaims`
