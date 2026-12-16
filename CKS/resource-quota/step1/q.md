
> <strong>Useful Resources</strong>: [Resource Quotas](https://kubernetes.io/docs/concepts/policy/resource-quotas/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening in namespace `team-a` with a `ResourceQuota`.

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

Validate it:

* Create objects until a limit is hit and the next one is rejected with `exceeded quota`
* `kubectl describe quota` shows used versus hard

Note: `kube-root-ca.crt` already counts as one ConfigMap
