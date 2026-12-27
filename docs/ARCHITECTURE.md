# Architecture

## Overview

Portable Offline AI is currently a lightweight launcher around the `llama.cpp` inference server. The project keeps the launcher, model, and platform-specific runtime under one directory so that the directory can be placed on removable storage.

## Runtime flow

```text
USB / project directory
        |
        +--> start.bat (Windows) or start.sh (Linux)
                    |
                    +--> validate platform runtime exists
                    |
                    +--> validate expected GGUF model exists
                    |
                    +--> launch llama-server
                              |
                              +--> bind to 127.0.0.1:8080
                                        |
                                        +--> browser connects locally
```

## Components

| Component | Responsibility | Current implementation |
|---|---|---|
| `start.bat` | Start Windows inference server | Windows batch launcher |
| `start.sh` | Start Linux inference server | Bash launcher |
| `runtime/win/` | Hold Windows server and DLL dependencies | Downloaded separately; not committed |
| `runtime/linux/` | Hold Linux server executable | Downloaded separately; not committed |
| `models/` | Hold GGUF model weights | Downloaded separately; not committed |
| `chats/` | Reserved for portable chat data | No persistence implementation yet |
| `materials/` | User-managed files | Not read by the launcher currently |

## Server configuration

Both launchers currently use:

- Host: `127.0.0.1`
- Port: `8080`
- Context size: `4096`
- Model: `Llama-3.2-3B-Instruct-Q4_K_M.gguf`

The Linux launcher additionally supplies CORS-related arguments. Keep configuration changes consistent with the actual options supported by the llama.cpp build being used.

## Important boundaries

This repository does not currently include:

- A custom frontend or application backend.
- Automatic model or runtime installation.
- Encrypted chat storage or portable conversation history.
- A hardware auto-detection layer.
- A cross-distribution Linux packaging system.
- A mechanism that guarantees no host-system traces.

The browser interface is provided by the selected llama.cpp server build. Browser data storage behavior is controlled by that interface and the browser, not by the `chats/` folder in this version.

## Portability model

The project directory is intended to travel as a unit. The operating system still needs to be able to execute the included runtime:

- Windows requires a compatible x64 executable and its DLL dependencies.
- Linux requires an executable built for a compatible architecture and system-library environment.
- The model must fit the available memory and the selected context configuration.

A USB drive alone cannot make a binary portable across incompatible operating systems or CPU architectures.
