
> <strong>Useful Resources</strong>: [Admission Controllers](https://kubernetes.io/docs/reference/access-authn-authz/admission-controllers/)<br>
> <strong>Tip</strong>: `NodeRestriction` limits each kubelet to its own node and the Pods running on it, so one compromised node cannot tamper with the rest of the cluster.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening of the admission controllers on the `kube-apiserver`:

* Enable `NodeRestriction`
* Disable `DefaultStorageClass`

Wait until `kubectl get nodes` works again.

Validate (optional):

* The flags are in the running process (`ps aux | grep kube-apiserver`)

Note: The `kube-apiserver` restarts every time its manifest changes, give it a minute to boot (also right after the scenario starts)

Note: The default plugins are listed by `kubectl -n kube-system exec kube-apiserver-controlplane -- kube-apiserver -h | grep -A2 enable-admission-plugins`
