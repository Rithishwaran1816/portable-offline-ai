<div align="center">

# Portable Offline AI

**Your AI workspace. Your USB drive. Your machine.**

A local-first LLM launcher designed to keep the model, runtime, and project workspace together on removable storage.

[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux-55D6E8?style=flat-square)](#compatibility)
[![Inference](https://img.shields.io/badge/inference-local-A78BFA?style=flat-square)](#how-it-works)
[![Network](https://img.shields.io/badge/server-127.0.0.1-55D6E8?style=flat-square)](#privacy-and-security)

</div>

---

## Why this project?

Portable Offline AI explores a simple idea: carry a local language model and its runtime on a USB drive, then launch it on a compatible Windows or Linux computer without relying on a hosted AI API for inference.

The repository contains lightweight launch scripts. Large model files and platform-specific runtime binaries are downloaded separately and are intentionally not stored in Git.

## Current capabilities

- **Local inference:** Uses a GGUF model with the `llama.cpp` server.
- **USB-oriented layout:** Keeps runtime, model, chats, and materials directories under one project root.
- **Windows launcher:** `start.bat` starts the Windows server binary.
- **Linux launcher:** `start.sh` starts the Linux server binary.
- **Loopback binding:** The launchers bind the inference server to `127.0.0.1`.
- **Startup readiness:** Waits for the server health endpoint before opening the browser.
- **Port conflict detection:** Stops with a clear message if port 8080 is already occupied.
- **No cloud inference API:** Once the model and runtime are available locally, inference does not require an external AI API.

> **Scope note:** This version is a local server launcher, not a custom chat application. It does not yet implement encrypted portable chat history, automatic model downloads, or guaranteed zero-trace operation on a host computer.

## How it works

1. Store the project directory on a USB drive.
2. Add a compatible `llama-server` binary and its required dependencies to the platform runtime folder.
3. Place the selected GGUF model in `models/` using the expected filename.
4. Run the launcher for the current operating system.
5. The launcher checks that port 8080 is free, starts the server, and polls `GET /health` until the model is ready.
6. The browser opens at `http://127.0.0.1:8080`.

The readiness check uses the documented llama.cpp server health endpoint. A successful HTTP 200 response indicates that the model is loaded and the server is ready. See the [llama.cpp server API documentation](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md#api-endpoints).

See [the architecture guide](docs/ARCHITECTURE.md) for the component flow and current limitations.

## Repository layout

```text
portable-offline-ai/
├── .github/
├── docs/
│   ├── ARCHITECTURE.md
│   ├── SECURITY.md
│   └── ROADMAP.md
├── runtime/
│   ├── win/                 # llama-server.exe and required DLLs (not committed)
│   └── linux/               # llama-server binary (not committed)
├── models/                  # GGUF model files (not committed)
├── chats/                   # reserved for future portable chat storage
├── materials/               # user-managed documents and reference files
├── start.bat
├── start.sh
├── .gitignore
└── README.md
```

The `.gitkeep` files preserve the empty directories in Git. Runtime binaries, model weights, personal chat data, and user materials are excluded.

## Requirements

- A USB drive with enough free space for the model and runtime.
- Windows 10/11 x64 or a compatible 64-bit Linux distribution.
- A compatible CPU build of [llama.cpp](https://github.com/ggml-org/llama.cpp).
- A GGUF model supported by the selected llama.cpp build.
- Enough available RAM for the model and context size.
- `curl` available on both platforms for the startup health check. Windows 10/11 generally includes `curl.exe`; Linux users may need to install the `curl` package.

The launchers currently expect this model filename:

```text
models/Llama-3.2-3B-Instruct-Q4_K_M.gguf
```

You may use another model, but update the `MODEL` path in `start.sh` and the corresponding model path in `start.bat`. Always review a model's license and usage terms before downloading it.

## Setup

### 1. Get the project

Clone the repository, or download the source and copy it to your USB drive:

```bash
git clone https://github.com/Rithishwaran1816/portable-offline-ai.git
cd portable-offline-ai
```

### 2. Add the model

Download a compatible GGUF model and place it at:

```text
models/Llama-3.2-3B-Instruct-Q4_K_M.gguf
```

Model weights are not included in this repository.

### 3. Add the Windows runtime

Download a compatible Windows x64 CPU release/build of llama.cpp. Place `llama-server.exe` and all required DLL dependencies inside:

```text
runtime/win/
```

The expected executable path is `runtime/win/llama-server.exe`.

### 4. Add the Linux runtime

Download or build a compatible Linux x86_64 CPU version of llama.cpp. Place the executable at:

```text
runtime/linux/llama-server
```

Then make it executable:

```bash
chmod +x runtime/linux/llama-server
```

The binary must be compatible with the target distribution and its system libraries. A binary built for one Linux distribution may not run on another without compatible dependencies.

## Run

### Windows

Double-click `start.bat`, or run it from Command Prompt:

```bat
start.bat
```

### Linux

From the project directory:

```bash
bash start.sh
```

The launcher validates the runtime and model, checks whether port 8080 is occupied, starts the server, and waits up to 120 seconds for the health endpoint to report readiness. The browser opens only after the model is ready. Keep the launcher terminal open while using the model, and stop the server with `Ctrl+C`.

### Open the local interface

Visit:

```text
http://127.0.0.1:8080
```

## Compatibility

| Platform | Repository status |
|---|---|
| Windows 10/11 x64 | Windows launcher included; verify the runtime on the target machine |
| Arch Linux x86_64 | Linux launcher included; runtime compatibility depends on the binary installed |
| Ubuntu / Fedora | Not yet verified as a supported runtime target |

A launcher script being present does not by itself prove that a particular runtime binary works on every distribution. Please report tested OS versions and runtime builds when contributing compatibility results.

## Privacy and security

This project is designed for local inference, but local execution is not the same as complete anonymity or zero traces.

- The provided launchers bind the server to `127.0.0.1`, not a public network interface.
- Prompts sent to this local server are processed by the local model; no hosted inference API is configured by these launchers.
- The operating system, browser, USB subsystem, antivirus, or other host software may still create normal records.
- The `chats/` directory is currently only a reserved project folder. This version does **not** configure portable chat-history persistence there.
- Browser-based chat data may be stored by the browser on the host computer, depending on the interface and browser behavior.
- Do not expose the server to a LAN or the public internet without designing and testing additional access controls.

Read [SECURITY.md](docs/SECURITY.md) before using the project with sensitive information.

## Troubleshooting

### Runtime not found

Check that the platform-specific executable exists:

- Windows: `runtime/win/llama-server.exe`
- Linux: `runtime/linux/llama-server`

### Model not found

Check the exact filename and location under `models/`. The launchers currently use the Llama 3.2 3B Q4_K_M example filename.

### Linux permission denied

Run:

```bash
chmod +x runtime/linux/llama-server
```

### Port 8080 is already in use

The launcher will stop before starting a second server. Stop the other process using port 8080, or change the host/port consistently in the launcher and the URL.

### Server does not become ready

The launchers wait up to 120 seconds for `GET /health` to return HTTP 200. If the timeout is reached, check the server output for an incompatible runtime, missing shared libraries, insufficient memory, or an invalid model file.

### Missing shared libraries on Linux

The runtime may depend on system libraries not installed on the target distribution. Use a compatible build of llama.cpp or install the required dependencies from trusted distribution repositories.

## Technology

- [llama.cpp](https://github.com/ggml-org/llama.cpp)
- GGUF model format
- Windows Batch
- Bash
- Local CPU inference

## Roadmap

See [docs/ROADMAP.md](docs/ROADMAP.md) for planned work, including portable chat storage, runtime validation, and broader compatibility testing.

## License

No project-level `LICENSE` file is currently included. Until one is added, do not assume that this repository's code is released under an open-source license. Third-party runtimes and model weights remain subject to their own licenses.

---

<div align="center">

Built by **[Rithishwaran K](https://github.com/Rithishwaran1816)**

[GitHub repository](https://github.com/Rithishwaran1816/portable-offline-ai) · [Report an issue](https://github.com/Rithishwaran1816/portable-offline-ai/issues)

</div>
