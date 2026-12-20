
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

<br>

Oh, but `data` is a special namespace.

All the applications use it to store data (`redis`, TCP `6379`), and the application namespaces are labeled `type=app`.

Open only what is needed:

* The applications must reach `redis` on TCP `6379`
* Keep the default deny

Validate it:

* `finance` and `commerce` reach `redis`, but `finance` still cannot reach `commerce`
* Save the response `finance` gets from `redis` to `/root/allowed.txt`

Note: A connection needs two open doors, the egress of the source and the ingress of the destination. A `podSelector` alone only looks at the namespace of the policy
