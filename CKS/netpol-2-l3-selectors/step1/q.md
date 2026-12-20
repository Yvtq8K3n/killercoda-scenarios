
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

The cluster has:

* Namespace `app`: the Pods `db` (label `role=db`), `backend` (label `role=backend`) and `other`
* Namespace `prod` (labeled `env=prod`): the Pod `client`
* Namespace `stranger`: the Pod `client`

Ensure proper hardening in namespace `app`:

* Deny all ingress and egress by default

Then focus on **L3**, allowing ingress to the `db` Pods with one rule per selector:

* A Pod: `podSelector` `role=backend`
* A namespace: `namespaceSelector` `env=prod`
* An IP range: `ipBlock` `172.16.100.0/28`, with an `except` for `172.16.100.5`

Validate it:

* `prod/client` can reach `db` on TCP `3306`
* `stranger/client` cannot

Note: Only namespace `app` gets NetworkPolicies, `prod` and `stranger` stay as they are

Note: Get the IP with `kubectl -n app get pod db -o jsonpath='{.status.podIP}'` and test with `kubectl -n prod exec client -- wget -qO- -T 2 http://<db-ip>:3306/hostname`
