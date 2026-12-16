
> <strong>Useful Resources</strong>: [Linux capabilities](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#set-capabilities-for-a-container)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Create a Pod `cap-pod` in the `default` namespace (image `busybox:1.36`, command `sleep 1h`).

Harden its capabilities:

* Drop **ALL** capabilities
* Add back only `NET_BIND_SERVICE`

Validate it:

* `chown` fails with `Operation not permitted` (it needs `CHOWN`)

    `kubectl exec cap-pod -- chown 1:1 /tmp`{{exec}}

* `date -s` fails with `Operation not permitted` (it needs `SYS_TIME`)

    `kubectl exec cap-pod -- date -s "2030-01-01 00:00:00"`{{exec}}

* `CapEff` in `/proc/1/status` only holds `NET_BIND_SERVICE`

    `kubectl exec cap-pod -- grep CapEff /proc/1/status`{{exec}}

Note: `0000000000000400` is the bit for `NET_BIND_SERVICE`
