
> <strong>Useful Resources</strong>: [Auditing](https://kubernetes.io/docs/tasks/debug/debug-cluster/audit/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Create the Audit Policy in `/etc/kubernetes/audit-policy.yaml`:

* Log everything at level `Metadata`
* Exclude the noise:
    * Do not log the non-resource URLs `/healthz*`, `/livez*` and `/readyz*`
    * Do not log the `RequestReceived` stage

Enable audit logging on the `kube-apiserver`:

* Use the policy file `/etc/kubernetes/audit-policy.yaml`
* Write the log to `/var/log/kubernetes/audit/audit.log`
* Keep at most `3` old log files

Wait until `kubectl get nodes` works again.

Note: Don't forget to mount the policy file and the log directory into the kube-apiserver Pod
