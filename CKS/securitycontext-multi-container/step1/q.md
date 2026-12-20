
> <strong>Useful Resources</strong>: [Security Context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Create a Deployment `multi` (1 replica) whose Pod has 3 containers: `app`, `logger` and `sidecar`.
All use the image `busybox:1.36` and the command `sleep 1h`.

Set the defaults for the whole Pod:

* Run as non-root: `runAsNonRoot: true`
* Run as user `1000`

Then override only the `sidecar` container:

* Run as user `0`
* Drop **ALL** capabilities, but add back only `NET_ADMIN`

Validate it, in each container:

* `id` shows the right user
* `CapEff` in `/proc/1/status` shows the right capabilities

Note: A container inherits the `securityContext` of the Pod for everything it does not specify. A container setting overrides the Pod setting, so `sidecar` also needs `runAsNonRoot: false`
