
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: A Pod that no policy selects accepts traffic from anyone. Once a policy selects it, only what you list gets in.<br>
> Each selector is a way of saying who is allowed in. The more precise the identity, the smaller the exposure.
> * `podSelector` - one workload, by its labels
> * `namespaceSelector` - everything running in a namespace, so you trust all of it
> * `ipBlock` - a range outside the cluster. Pod IPs change, so do not use it for Pods. `except` carves out hosts you do not trust

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

`db` stores customer data, and today any Pod in the cluster can reach it.

The cluster has:

* Namespace `app`: the Pods `db` (label `role=db`), `backend` (label `role=backend`) and `other`
* Namespace `prod` (labeled `env=prod`): the Pod `client`
* Namespace `stranger`: the Pod `client`, which belongs to another team

Ensure proper hardening in namespace `app`:

* Deny all ingress and egress by default

Then focus on **L3**, allowing ingress to the `db` Pods only for those with a reason to reach them, one rule per selector:

* `backend`, the application that uses the data: `podSelector` `role=backend`
* Everything in the production environment: `namespaceSelector` `env=prod`
* The office network `172.16.100.0/28`, except the compromised workstation `172.16.100.5`: `ipBlock`

Validate it:

* `prod/client` can reach `db` on TCP `3306`
* `stranger/client` cannot

Note: Only namespace `app` gets NetworkPolicies, `prod` and `stranger` stay as they are

Note: Get the IP with `kubectl -n app get pod db -o jsonpath='{.status.podIP}'` and test with `kubectl -n prod exec client -- wget -qO- -T 2 http://<db-ip>:3306/hostname`
