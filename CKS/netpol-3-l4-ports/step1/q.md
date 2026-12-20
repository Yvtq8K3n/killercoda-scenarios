
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: L4 decides which ports and protocols are open on a Pod, no matter who connects (that is L3).

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening in namespace `app`:

* By default all ingress and egress should be denied

Focusing on **L4**, allow ingress to `db` pods on:

* `TCP/3306`
* `UDP/5353`
* The port range `8000-8100` on TCP (`endPort`)

And allow egress only to DNS:

* Port `53` on `UDP` and `TCP`

Validate (optional):

* `external/client` can reach `db` on `3306`
* Any other port (for example `9000`) or protocol is blocked

Note: For this challenge, only apply default deny to `app` namespace
