
> <strong>Useful Resources</strong>: [Restrict a Container's Syscalls with seccomp](https://kubernetes.io/docs/tutorials/security/seccomp/)

<br>

Validate (optional):

The profile blocks something. Find out from inside the Pod:

* Read the profile and see which syscalls it blocks
* Open a shell in `audit-nginx` and run a command that makes one of them
* Check the error you get, and that other commands still work
