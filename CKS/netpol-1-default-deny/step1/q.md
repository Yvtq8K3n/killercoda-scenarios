
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: By default Kubernetes lets every Pod talk to every other Pod, in any namespace. That is not good: one compromised Pod can reach everything.<br>
> Deny both directions: ingress stops others from reaching a Pod, egress stops a compromised Pod from calling out.
> * `podSelector: {}` - an empty selector picks every Pod in the namespace

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

The cluster has no NetworkPolicy, so every Pod can talk to every other Pod:

* `app-finance`: the Pod `finance`
* `app-commerce`: the Pod `commerce`
* `data`: the Pod `redis`, listening on TCP `6379`

Ensure proper hardening:

* Deny all ingress and egress by default in **all** three namespaces

Validate it:

* `finance` (in `app-finance`) can no longer reach `redis` (in `data`, TCP `6379`)

    `kubectl -n app-finance exec finance -- wget -qO- -T 2 http://$(kubectl -n data get pod redis -o jsonpath='{.status.podIP}'):6379/hostname`{{exec}}
