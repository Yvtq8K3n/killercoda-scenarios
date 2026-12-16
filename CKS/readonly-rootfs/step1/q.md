
> <strong>Useful Resources</strong>: [Security Context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) , [emptyDir](https://kubernetes.io/docs/concepts/storage/volumes/#emptydir)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Pod `web` (image `nginx:1.25`) runs with `readOnlyRootFilesystem: true` and keeps crashing.

Fix the Pod `web`:

* Find out which paths nginx needs to write to
* Mount an `emptyDir` on **only** those paths
* Keep `readOnlyRootFilesystem: true`
* Keep the Pod name `web`

Validate it:

* Writing to a mounted path works
* Writing anywhere else fails with `Read-only file system`

Wait until the Pod `web` is `Running`.

Note: A Pod's volumes can't be edited in place, recreate the Pod
