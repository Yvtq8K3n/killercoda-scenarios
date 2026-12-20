
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: L3 decides who may reach a Pod by identity or address, never by port (that is L4).<br>
> Each selector is a way of saying who is allowed in. The more precise the identity, the smaller the exposure.
> * `podSelector` - one workload, by its labels
> * `namespaceSelector` - everything running in a namespace, so you trust all of it
> * `ipBlock` - a range outside the cluster. Pod IPs change, so do not use it for Pods. `except` carves out hosts you do not trust
> * `namespaceSelector` and `podSelector` in the same `from` entry are an AND (that Pod in that namespace), in separate entries they are an OR

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening in namespace `app`:

* By default all ingress and egress should be denied

Focusing on **L3**, allow ingress to `db` pods, one rule per selector:

* A Pod: `podSelector` `role=backend`
* A namespace: `namespaceSelector` `env=prod`
* An IP range: `ipBlock` `172.16.100.0/28`, with an `except` for `172.16.100.5`

Validate (optional):

* `prod/client` can reach `db` on TCP `3306`
* `external/client` cannot

Note: For this challenge, only apply default deny to `app` namespace
