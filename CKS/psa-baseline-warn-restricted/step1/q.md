
> <strong>Useful Resources</strong>: [Pod Security Admission](https://kubernetes.io/docs/concepts/security/pod-security-admission/) , [Enforce Pod Security Standards with Namespace Labels](https://kubernetes.io/docs/tasks/configure-pod-container/enforce-standards-namespace-labels/)<br>
> <strong>Tip</strong>: You do not need a YAML file, the modes are just namespace labels.
> * Add both with a single `kubectl label ns` command.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Create the namespace:

* Create a namespace `beta`

Configure Pod Security Admission on it, with two modes at once:

* **Enforce** the `baseline` profile
* **Warn** on the `restricted` profile

Validate it:

* A privileged Pod is rejected in `beta`

    `kubectl run priv-test --image=nginx --privileged -n beta`{{exec}}

* A plain `nginx` Pod is admitted (with a warning)

    `kubectl run ok-test --image=nginx -n beta`{{exec}}

Note: The labels follow `pod-security.kubernetes.io/<mode>=<profile>`
