This Source Code is licensed under the Mozilla Public License version 2.0.
See the LICENSE file in the project root for full license information.
----------------------------------------------------------------------------

# Memu (Modular Emulator)

An advanced modular emulator framework with a highly isolated build system based on Linux namespaces and Alpine Linux.

## Quick Start

### 1. Sandbox Initialization
The build system uses a set of isolated chroot environments (sandboxes) to ensure a clean and reproducible build. Before the first build, you must initialize the sandbox:

```bash
./build.sh --init [options]
```
Available options include architecture (`-a`), Alpine branch (`-b`), and custom bind mounts (`-i`).

### 2. Building the Project
To build the emulator:
```bash
./build.sh [variant] [output_name]
```
Example: `./build.sh debug x86_emu`

## Architecture Overview

### Build Flow
`build.sh` (Entry Point) $\rightarrow$ `core.tools.builder` (Build Engine) $\rightarrow$ `unshare` (Linux Namespaces) $\rightarrow$ `overlayfs` $\rightarrow$ `Alpine Linux chroot`

### Components
The project is split into modular components located in the `components/` directory. Each component is managed as a **git submodule**, allowing them to be developed and versioned independently.

## Component Naming Convention

Components follow a three-part structure: `<prefix>.<purpose>.<identifier>`

### 1. Prefix (Project Scope)
- `core.` : Base project components. Essential and provided with the original version and all forks.
- `community.` : Custom components created by the community.
- `fix.` : Local components designed to fix or override `core.` component behavior.

### 2. Purpose (Functional Area)
Describes the primary responsibility of the component.
Examples: `memory`, `core`, `orchestrator`, `parser`, `common`, `toolchain`, `tools`.

### 3. Identifier (Implementation Level/Target)
Defines the completeness or the specific target:
- `.generic` : Initial functional implementation/framework.
- `.full` : Complete implementation.
- `.noarch` : Architecture-independent POSIX scripts.
- `.<arch/os>` : Specific target (e.g., `.mips32`, `.x86`, `.mac`, `.linux.x86`).

...
#### Examples:
- `core.common.generic` : Base project -> Common tools -> Generic.
- `core.tools.alpine` : Base project -> Tools -> Alpine environment.
- `core.fcode.mips32` : Base project -> F-code system -> MIPS32 runtime.

## License
This project is licensed under the **Mozilla Public License 2.0**. See the [LICENSE](LICENSE) file for details.
