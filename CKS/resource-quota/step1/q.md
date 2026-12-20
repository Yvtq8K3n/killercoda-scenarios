
> <strong>Useful Resources</strong>: [Resource Quotas](https://kubernetes.io/docs/concepts/policy/resource-quotas/)<br>
> <strong>Tip</strong>: A workload without limits can crash a cluster by starving all its resources.<br>
> A LimitRange caps a Pod inside a namespace, a ResourceQuota caps the namespace as a whole.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening in namespace `team-a`, with a `ResourceQuota`:

Compute:

* `requests.cpu`: `1`
* `limits.cpu`: `2`
* `requests.memory`: `1Gi`
* `limits.memory`: `2Gi`

Object counts:

* `pods`: `3`
* `secrets`: `2`
* `configmaps`: `3`
* `services`: `2`

Storage:

* `requests.storage`: `5Gi`

Validate (optional):

* `kubectl describe quota` shows used versus hard
* Creating objects beyond a limit is rejected with `exceeded quota`

Note: `kube-root-ca.crt` already counts as one ConfigMap
