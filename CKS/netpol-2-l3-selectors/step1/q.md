
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: A Pod that no policy selects accepts traffic from anyone. Once a policy selects it, only what you list gets in.<br>
> Each selector is a way of saying who is allowed in. The more precise the identity, the smaller the exposure.
> * `podSelector` - one workload, by its labels
> * `namespaceSelector` - everything running in a namespace, so you trust all of it
> * `ipBlock` - a range outside the cluster. Pod IPs change, so do not use it for Pods. `except` carves out hosts you do not trust

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

The cluster has:

* Namespace `app`: the Pods `db` (label `role=db`), `backend` (label `role=backend`) and `other`
* Namespace `prod` (labeled `env=prod`): the Pod `client`
* Namespace `external`: the Pod `client`

Ensure proper hardening in namespace `app`:

* By default all ingress and egress should be denied

Focusing on **L3**, allow ingress to `db` pods, one rule per selector:

* A Pod: `podSelector` `role=backend`
* A namespace: `namespaceSelector` `env=prod`
* An IP range: `ipBlock` `172.16.100.0/28`, with an `except` for `172.16.100.5`

Validate:

* `prod/client` can reach `db` on TCP `3306`

    `kubectl -n prod exec client -- wget -qO- -T 2 http://$(kubectl -n app get pod db -o jsonpath='{.status.podIP}'):3306/hostname`{{exec}}

* `external/client` cannot

    `kubectl -n external exec client -- wget -qO- -T 2 http://$(kubectl -n app get pod db -o jsonpath='{.status.podIP}'):3306/hostname`{{exec}}

Note: For this challenge, only apply default deny to `app` namespace
