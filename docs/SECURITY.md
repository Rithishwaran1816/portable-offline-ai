# Security and Privacy Notes

Portable Offline AI is intended for local inference. It is not a forensic anti-tracing tool and does not promise anonymity or zero host traces.

## Network exposure

The launchers bind the inference server to `127.0.0.1` on port `8080`. This normally makes it reachable from the same machine rather than other devices on the network.

- Do not change the host to `0.0.0.0` unless you have designed and tested appropriate access controls.
- The current launchers do not configure authentication.
- Other software running under the same user account may be able to connect to the local endpoint.
- Review the actual command line and server behavior when changing llama.cpp versions.

## Data handling

- Model weights are stored in `models/` and are excluded from Git.
- User files placed in `chats/` or `materials/` are excluded from Git.
- The current launcher does not implement writing conversations to `chats/`.
- A browser interface may store state in the browser profile on the host computer. Do not assume that chat data follows the USB drive.
- The operating system may record USB connections, executable launches, recent files, caches, paging activity, or other normal system events.

## Safe operating practices

1. Download runtime binaries from the official llama.cpp project or a trusted build source.
2. Verify checksums or release signatures when the publisher provides them.
3. Review model provenance, license, and usage restrictions.
4. Do not place secrets, credentials, or highly sensitive documents into an untrusted model interface.
5. Keep the server bound to loopback unless remote access is an intentional, secured requirement.
6. Eject removable storage safely and protect it from physical loss.

## Threat-model limitations

This project does not currently provide disk encryption, encrypted model storage, secure deletion, process isolation, host cleanup, or protection against a compromised host. Deleting a file from a USB drive does not necessarily securely erase its underlying data.

For sensitive use, rely on operating-system and storage encryption, a trusted host, and a threat model appropriate to the data.
