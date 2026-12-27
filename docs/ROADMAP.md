# Roadmap

This roadmap distinguishes what exists in the repository from work that is still planned. A feature should only move to **Implemented** after code and tests demonstrate it.

## Current baseline

- [x] Windows batch launcher.
- [x] Linux Bash launcher.
- [x] Local server binding to `127.0.0.1`.
- [x] Expected model and runtime existence checks.
- [x] Port availability check before startup.
- [x] Health-endpoint readiness polling before opening the browser.
- [x] Startup timeout and early-exit error handling.
- [x] Ignore rules for large model and runtime files.
- [ ] Automated cross-platform integration tests.
- [ ] Runtime download and checksum verification.
- [ ] Configurable model path, context size, and port.
- [ ] Verified compatibility matrix for Windows and Linux distributions.

## Next engineering milestones

### 1. Reliable startup — implemented, awaiting platform tests

- [x] Check whether port 8080 is already occupied.
- [x] Wait for the server health endpoint before opening the browser.
- [x] Print actionable errors when the server exits or times out.
- [x] Keep Windows and Linux startup behavior aligned.
- [ ] Validate on real Windows and Arch Linux runtime installations.

### 2. Configuration

- Add a documented configuration file or environment-based overrides.
- Validate model path, runtime path, context size, and port.
- Provide safe defaults and clear validation messages.

### 3. Portable conversation storage

- Select or build a frontend that can explicitly store conversations under the USB project directory.
- Make the storage location configurable.
- Document the limits of browser-based storage.
- Consider encryption and a user-controlled export/import format before storing sensitive conversations.

### 4. Runtime and hardware compatibility

- Document supported CPU architectures and runtime builds.
- Add checks for common missing-library and incompatible-binary errors.
- Test on Windows and multiple Linux distributions before marking them supported.

### 5. Release quality

- Add shell linting and launcher tests to CI.
- Publish checksums for project-provided release artifacts, if any.
- Add versioned setup instructions and release notes.

## Non-goals

The project will not claim guaranteed zero host traces, invisible execution, or protection from a compromised operating system. The goal is a useful, transparent, local-first AI workspace.
