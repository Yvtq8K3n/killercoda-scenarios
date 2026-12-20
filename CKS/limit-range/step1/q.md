
> <strong>Useful Resources</strong>: [Limit Ranges](https://kubernetes.io/docs/concepts/policy/limit-range/)<br>
> <strong>Tip</strong>: A ResourceQuota caps the namespace, but one Pod can still eat all of it. A LimitRange caps each container, Pod and PVC, and fills in defaults for the ones that declare nothing.<br>
> Once a quota covers cpu or memory, Pods without requests and limits are rejected, so the defaults are what keeps them running.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening in namespace `team-a`, with a `LimitRange`:

For each **container**:

* `default` (limits): cpu `500m`, memory `256Mi`
* `defaultRequest`: cpu `100m`, memory `128Mi`
* `min`: cpu `50m`, memory `64Mi`
* `max`: cpu `1`, memory `512Mi`

For each **Pod**:

* `max`: cpu `2`, memory `1Gi`

For each **PersistentVolumeClaim**:

* `min` storage `1Gi`, `max` storage `5Gi`

Validate (optional):

* A Pod with no resources gets the defaults
* A Pod below the `min` or above the `max`, or a PVC outside `1Gi`-`5Gi`, is rejected
