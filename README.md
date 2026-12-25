
# Portable Offline AI

A portable, privacy-focused offline AI assistant powered by local Large Language Models (LLMs), designed to run directly from a USB drive on Windows and Linux.

Run your own AI locally without depending on cloud AI services or sending prompts to external AI APIs.

## Features

- **Offline AI:** Run a local LLM without an internet connection after setup.
- **USB portability:** Keep the model, runtime and project files together.
- **Windows support:** Launch using a Windows batch file.
- **Linux support:** Launch using a Bash script.
- **Local access:** AI server listens on `127.0.0.1`.
- **Privacy-focused:** Prompts are processed locally by the model.
- **CPU compatibility:** Uses a CPU-based llama.cpp runtime.

## Project Structure

```text
portable-offline-ai/
│
├── README.md
├── .gitignore
├── start.bat
├── start.sh
│
├── runtime/
│   ├── win/
│   │   ├── llama-server.exe
│   │   └── Required DLL files
│   │
│   └── linux/
│       └── llama-server
│
├── models/
│   └── Llama-3.2-3B-Instruct-Q4_K_M.gguf
│
├── chats/
│
└── materials/
```

**Note:** Runtime binaries, AI models and personal data are intentionally excluded from this Git repository because of their size and platform-specific requirements.

## Requirements

- USB drive with sufficient free storage.
- Windows 10/11 or a compatible 64-bit Linux distribution.
- A compatible `llama.cpp` server binary.
- A GGUF-compatible language model.
- Sufficient RAM for the selected model.

The example configuration uses Llama 3.2 3B Instruct in Q4_K_M GGUF format.

## Setup

### 1. Clone the Repository

```bash
git clone https://github.com/Rithishwaran1816/portable-offline-ai.git
cd portable-offline-ai
```

### 2. Download the AI Model

Obtain a compatible GGUF model separately and place it inside the `models/` directory.

The example launcher expects:

```text
models/Llama-3.2-3B-Instruct-Q4_K_M.gguf
```

Use models you are legally permitted to download and run. Review the model's license before use.

### 3. Set Up the Windows Runtime

Download a compatible Windows x64 CPU build of [llama.cpp](https://github.com/ggml-org/llama.cpp).

Extract `llama-server.exe` and its required DLL dependencies into:

```text
runtime/win/
```

Ensure that the following file exists:

```text
runtime/win/llama-server.exe
```

### 4. Set Up the Linux Runtime

Download or build a compatible Linux x86_64 CPU version of [llama.cpp](https://github.com/ggml-org/llama.cpp).

Place the `llama-server` executable inside:

```text
runtime/linux/
```

On Linux, make sure the binary has execute permission:

```bash
chmod +x runtime/linux/llama-server
```

The Linux runtime must be compatible with the target distribution and its system libraries.

## Running the AI

### Windows

Double-click:

```text
start.bat
```

The launcher checks for the runtime and model, starts the local server and opens the browser.

### Linux

Open a terminal in the project directory and run:

```bash
bash start.sh
```

The launcher checks the runtime and model before starting the server.

### Access the Local AI Interface

Once the server is running, open:

```text
http://127.0.0.1:8080
```

Keep the terminal running while using the AI.

Stop the server using `Ctrl + C`.

## Offline Usage

After the model and required runtime files have been downloaded and configured, the local inference server can operate without an internet connection.

No cloud AI API is required for local inference.

## Privacy and Security

- The server binds to `127.0.0.1`, restricting access to the local machine by default.
- Prompts are processed by the local model.
- Model files and personal chat data are not committed to this repository.
- The project does not guarantee zero host traces. Operating systems may retain normal application, filesystem or USB activity records.
- Avoid exposing the local server to public networks without additional security configuration.

## Compatibility

| Platform | Status |
|---|---|
| Arch Linux x86_64 | Tested |
| Windows 10/11 x64 | Launcher provided; runtime should be verified on your system |
| Ubuntu / Fedora | Not yet verified |

The Linux binary was built and tested on Arch Linux. Other distributions may require different system libraries or a compatible runtime build.

## Troubleshooting

### Runtime Not Found

Check that the platform-specific `llama-server` binary is inside the correct `runtime/` directory.

### Model Not Found

Verify that the GGUF file is inside `models/` and that its filename matches the launcher configuration.

### Port Already in Use

Another application may already be using port `8080`. Stop that application before starting the AI server.

### Linux Permission Error

Run:

```bash
chmod +x runtime/linux/llama-server
```

### Linux Library Errors

The runtime may require system libraries that are missing or incompatible with your distribution.

## Technology

- [llama.cpp](https://github.com/ggml-org/llama.cpp)
- GGUF model format
- Local CPU inference
- Windows Batch
- Linux Bash

## License

This repository's code and documentation are provided under the license specified in the repository.

The llama.cpp runtime and downloaded AI models are subject to their respective licenses. They are not automatically covered by this repository's license.

---

**Developed by [Rithishwaran K](https://github.com/Rithishwaran1816)**

GitHub Repository: [Portable Offline AI](https://github.com/Rithishwaran1816/portable-offline-ai)
