
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: By default every Pod can talk to every other Pod, in any namespace. A NetworkPolicy only restricts the Pods it selects, so without a default deny a single forgotten Pod stays wide open. Start by denying everything, then open only what is needed. Namespaces that hold data are the first ones to close.
> * `podSelector: {}` - an empty selector picks every Pod in the namespace

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Namespace `data` runs `redis` (listening on TCP `6379`), which stores the sessions of the whole platform.
Namespace `app` has the Pods `backend` and `frontend`. Namespace `stranger` has a Pod `client` that belongs to another team.

Today every Pod in the cluster can reach `redis`. Let's harden it.

Ensure proper hardening in namespace `data`:

* Deny all ingress by default
* Deny all egress by default

Validate it:

* `stranger/client` cannot reach `redis`
* Save the output of that test to `/root/blocked.txt`

Note: Get the redis IP with `kubectl -n data get pod redis -o jsonpath='{.status.podIP}'`, then test with `kubectl -n stranger exec client -- wget -qO- -T 2 http://<redis-ip>:6379/hostname`. The error goes to stderr, so redirect it with `2>`
