
> <strong>Useful Resources</strong>: [Auditing](https://kubernetes.io/docs/tasks/debug/debug-cluster/audit/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Enable audit logging on the `kube-apiserver`:

* Policy file `/etc/kubernetes/audit-policy.yaml`: log everything at level `Metadata`, except the non-resource URLs `/healthz*`, `/livez*` and `/readyz*`, which must **not** be logged. Do not log the `RequestReceived` stage.
* Write the log to `/var/log/kubernetes/audit/audit.log` and keep at most `3` old log files.
* Make sure the policy file and the log directory are available **inside** the kube-apiserver Pod.
* Wait until `kubectl get nodes` works again.
