
> <strong>Useful Resources</strong>: [Security Context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) , [emptyDir](https://kubernetes.io/docs/concepts/storage/volumes/#emptydir)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Pod `web` (image `nginx:1.25`) runs with `readOnlyRootFilesystem: true` and keeps crashing.

* Find out which paths nginx needs to write to, and fix the Pod **without** removing `readOnlyRootFilesystem`. Mount an `emptyDir` on **only** those paths.
* The Pod must be `Running` and keep the name `web`.

Expected: writing to a mounted path works, writing anywhere else fails with `Read-only file system`.
