
> <strong>Useful Resources</strong>: [Resource Quotas](https://kubernetes.io/docs/concepts/policy/resource-quotas/)<br>
> <strong>Tip</strong>: A workload that can use every resource in a namespace can starve everything else, by accident or on purpose (a crypto-miner, a runaway loop). A ResourceQuota puts a ceiling on the namespace as a whole.<br>
> Counting objects limits what an attacker can create there, too.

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
