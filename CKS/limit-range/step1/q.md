
> <strong>Useful Resources</strong>: [Limit Ranges](https://kubernetes.io/docs/concepts/policy/limit-range/)<br>
> <strong>Tip</strong>: A ResourceQuota is the budget of the whole namespace, but one Pod can still spend all of it.<br>
> A LimitRange caps each Pod and gives defaults to the ones that declare nothing (a quota rejects those).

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
