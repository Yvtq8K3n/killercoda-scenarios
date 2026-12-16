
> <strong>Useful Resources</strong>: [Pod Security Admission](https://kubernetes.io/docs/concepts/security/pod-security-admission/) , [Enforce Pod Security Standards with Namespace Labels](https://kubernetes.io/docs/tasks/configure-pod-container/enforce-standards-namespace-labels/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

* Create a namespace `beta`.
* Make Pod Security Admission **enforce** the `baseline` profile and **warn** on `restricted` in that namespace (two modes at once).

Verify: a privileged Pod is rejected in `beta`, while a plain `nginx` Pod is admitted (with a warning).
