This Source Code is licensed under the Mozilla Public License version 2.0.
See the LICENSE file in the project root for full license information.
----------------------------------------------------------------------------

# AI Assistant Guidelines for Memu

This document serves as the source of truth for the AI assistant working on this project. Please read this file at the start of every session.

## Project Core Principles
- **Maximum Isolation**: Use `unshare`, `overlayfs`, and `chroot` (Alpine Linux) for all component-level operations.
- **Strict Modularity**: Everything is a component. Follow the naming convention: `<prefix>.<purpose>.<identifier>`.
- **Git-Based Components**: Each subdirectory in `components/` is a **git submodule**. Always ensure submodules are updated when adding or modifying components.
- **Dynamic Resolution**: Use the Alias & Dependency system. Never hardcode component names in `build.sh` if they can be resolved via tags in `component.env`.

## Technical Constraints
- **Build System**: 
  - `build.sh` is a slim entry point.
  - `components/core.tools.builder/core_build.sh` contains the actual build logic.
  - Toolchains must be activated dynamically based on the resolved component list.
- **Sandboxing**:
  - Use `SBOX_DIR` for sandbox storage.
  - Bind mount `/tmp` and `/run` specifically for each component.
  - Root filesystem is based on Alpine Linux (`core.tools.alpine`).

## AI Workflow Requirements
1. **Always Read Before Edit**: Never assume the state of a file. Use `read` to get the current content before applying `edit`.
2. **Respect Conventions**: Mimic the existing shell scripting style. Avoid unnecessary comments unless explicitly asked.
3. **Component Integrity**: When adding new components, always create a `component.env` with `ALIASES` and `DEPENDS`.
4. **Verification**: When modifying the build system, ensure that `build.sh --init` still works and that the resulting `merged` directories are correctly structured.
5. **Communication**: Be concise, direct, and avoid preamble/postamble.

## Key Directories
- `components/`: Source code and environment definitions.
- `sandbox/`: Temporary chroot environments (git-ignored).
- `build_out/`: Compilation artifacts.
