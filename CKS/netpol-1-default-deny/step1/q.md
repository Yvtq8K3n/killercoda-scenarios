
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: By default Kubernetes lets every Pod talk to every other Pod, in any namespace. That is not good: one compromised Pod can reach everything. Deny both directions: ingress stops others from reaching a Pod, egress stops a compromised Pod from calling out. Then open only what is needed.
> * `podSelector: {}` - an empty selector picks every Pod in the namespace

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

The namespaces `app` (`backend`, `frontend`), `data` (`redis`, listening on TCP `6379`) and `stranger` (`client`) have no NetworkPolicy, so every Pod can talk to every other Pod.

Ensure proper hardening:

* Deny all ingress and egress by default in **all** three namespaces

Validate it:

* `backend` can no longer reach `redis`
* Save the output of that test to `/root/blocked.txt`

Note: Get the redis IP with `kubectl -n data get pod redis -o jsonpath='{.status.podIP}'`, then test with `kubectl -n app exec backend -- wget -qO- -T 2 http://<redis-ip>:6379/hostname`. The error goes to stderr, so redirect it with `2>`
