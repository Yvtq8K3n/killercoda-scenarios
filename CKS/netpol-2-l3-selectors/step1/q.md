
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: L3 decides who may reach a Pod by identity or address, never by port (that is L4).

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
