
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

<br>

Oh, but `backend` needs to reach `redis` on TCP `6379`, and nobody else does.

Open only what is needed:

* `backend` to `redis` on TCP `6379`
* Keep the default deny

Validate it:

* `backend` reaches `redis`, `frontend` and `stranger/client` do not
* Save the response `backend` gets to `/root/allowed.txt`

Note: A connection needs two open doors, the egress of the source and the ingress of the destination. A `podSelector` alone only looks at the namespace of the policy
