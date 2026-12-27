# Architecture

## Overview

Portable Offline AI is currently a lightweight launcher around the `llama.cpp` inference server. The project keeps the launcher, model, and platform-specific runtime under one directory so that the directory can be placed on removable storage.

## Runtime flow

```text
USB / project directory
        |
        +--> start.bat (Windows) or start.sh (Linux)
                    |
                    +--> validate platform runtime and model
                    |
                    +--> check whether 127.0.0.1:8080 is occupied
                    |
                    +--> launch llama-server
                    |
                    +--> poll GET /health (up to 120 seconds)
                              |
                              +--> HTTP 200: model is ready
                                        |
                                        +--> open browser at 127.0.0.1:8080
```

If the port is already occupied, the launcher exits with an actionable message. If the server exits or does not become ready before the timeout, the launcher reports an error instead of opening the browser prematurely.

## Components

| Component | Responsibility | Current implementation |
|---|---|---|
| `start.bat` | Start Windows inference server | Batch launcher with port and readiness checks |
| `start.sh` | Start Linux inference server | Bash launcher with port and readiness checks |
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
- Readiness endpoint: `GET /health`
- Startup timeout: 120 seconds

The Linux launcher additionally supplies CORS-related arguments. Keep configuration changes consistent with the actual options supported by the llama.cpp build being used.

The llama.cpp server documents `GET /health` as returning HTTP 503 while the model is loading and HTTP 200 with a ready status after the model is loaded. See the [server API documentation](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md#api-endpoints).

## Components and process lifecycle

- The launchers validate expected runtime and model paths before starting.
- Both check whether the configured loopback port is already accepting connections.
- Both poll the health endpoint for up to 120 seconds.
- The browser is opened only after a successful health response.
- The Linux launcher tracks the child process and stops it when the launcher exits.
- The Windows launcher keeps the launcher console open while the server runs.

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
