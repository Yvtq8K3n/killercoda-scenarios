
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

The cluster has:

* Namespace `app`: the Pod `db`, listening on TCP `3306`, UDP `5353` and TCP `9000`
* Namespace `external`: the Pod `client`

Ensure proper hardening in namespace `app`:

* Deny all ingress and egress by default

Then focus on **L4**, allowing ingress to the `db` Pods on:

* `TCP/3306`
* `UDP/5353`
* The port range `8000-8100` (`endPort`) on TCP

And allow egress only to DNS:

* Port `53` on `UDP` and `TCP`

Validate it:

* `external/client` can reach `db` on `3306`
* Any other port (for example `9000`) or protocol is blocked

Note: Only namespace `app` gets NetworkPolicies, `external` stays as it is

Note: Test with `kubectl -n external exec client -- wget -qO- -T 2 http://<db-ip>:3306/hostname`
