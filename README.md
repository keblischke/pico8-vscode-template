# PICO-8 VS Code Template

A project template for developing PICO-8 games in VS Code instead of
working entirely inside the PICO-8 editor.

The template keeps game source code in regular Lua files, provides PICO-8 API
and syntax support for LuaLS, and assembles, minimizes, and launches the final
cartridge with one command.

## Requirements

Install the following tools before starting:

- [PICO-8](https://www.pico-8.com/) with the `pico8` executable available in `PATH`
- [Visual Studio Code](https://code.visualstudio.com/)
- [Git](https://git-scm.com/)
- [Just](https://github.com/casey/just), used to run project workflows
- [uv](https://docs.astral.sh/uv/), used to manage Python and build dependencies

## Getting Started

### 1. Create the project

Clone or download this repository and open its root folder in VS Code.

```sh
git clone <repository-url> <project-name>
cd <project-name>
code .
```

### 2. Run the setup

```sh
just setup
```

The setup script prompts for a project name, optional description, author name,
and author email. It then:

1. Updates `pyproject.toml` with the project metadata.
2. Updates the project name in `justfile`.
3. Creates `build/<project-name>.p8` and points it to the generated Lua file.
4. Configures LuaLS to load the PICO-8 definitions through its addon manager.
5. Installs `shrinko8` through uv.
6. Installs the VS Code Lua and highlight extensions.
7. Reinitializes Git for the new project.
8. Writes `.setup_complete` so setup cannot be run twice accidentally.

If setup has already been marked complete, remove `.setup_complete` before running
it again.

### 3. Build and run

Build the cartridge and launch it in PICO-8 with the build directory as its root:

```sh
just run
```

Build the cartridge:

```sh
just build
```

Launch PICO-8 with the build directory as its root:

```sh
just pico
```

### Checking the cartridge size

To check the cartridge size of the current build:

```sh
just check
```

### Updating Dependencies

To update Python dependencies:

```sh
just update
```

This upgrades uv dependencies while respecting the existing project
configuration.

PICO-8 API definitions are managed separately by LuaLS's addon manager. Use
the addon manager in VS Code to install or update the PICO-8 addon.

### Cleaning the Workspace

```sh
just clean
```

This removes `.venv`, `build`, and Python cache directories. Run `just setup`
only when initializing a fresh template copy; running it for an existing
project is not the supported update workflow.

VS Code also includes a **Run PICO-8** launch configuration. It executes
`just run` from the workspace root.

## Project Structure

```text
.
├── .github/
│   └── dependabot.yml           # Dependency update configuration
├── .vscode/
│   ├── lua/
│   │   ├── plugin.lua          # LuaLS PICO-8 source transformations
│   │   └── types/logger.lua    # LuaLS plugin logging types
│   ├── extensions.json         # Recommended VS Code extensions
│   ├── launch.json             # Build-and-run launch configuration
│   └── settings.json           # LuaLS, highlighting, and editor settings
├── .venv/                      # Generated local Python environment
├── build/
│   ├── template.p8             # Generated PICO-8 cartridge source
│   └── template.p8.png         # Generated runnable cartridge
├── cartridge/
│   ├── cartridge.ini           # Cartridge title, subtitle, and label path
│   └── cartridge.png           # 128 × 128 cartridge label image
├── src/
│   ├── config/                 # Project configuration
│   ├── constants/              # Shared immutable values
│   ├── entities/               # Game objects and their behavior
│   ├── managers/               # Cross-cutting game systems
│   └── main.lua                # Entry point and PICO-8 lifecycle hooks
├── util/
│   ├── build.py                # Resolves includes and prepares Lua source
│   ├── onboarding.sh           # Interactive project setup
│   ├── postprocess/            # Cartridge postprocessing
│   └── preprocess/             # Source preprocessing
├── .gitignore                  # Git ignore rules
├── .luarc.json                 # LuaLS workspace configuration
├── .python-version             # Supported Python version
├── LICENSE.md                  # Project license
├── README.md                   # Project documentation
├── justfile                    # Project commands
├── pyproject.toml              # Python project and dependency metadata
└── uv.lock                     # Locked Python dependencies
```

The build and dependency directories are generated or downloaded locally and are
ignored by Git.

## Source Layout and Includes

The game starts in [`src/main.lua`](src/main.lua). PICO-8's Lua source can be
split across files with directives:

```text
#include ./constants/screen.lua
#include ./entities/player.lua
```

Paths are resolved relative to the file that contains the directive.
[`util/build.py`](util/build.py) recursively expands includes into one
self-contained Lua file and removes comments and empty lines before the output
is passed to `shrinko8`.

To make a declaration available to included code while retaining `local` scope
in the source project, add `---@export` before the declaration:

```lua
---@export
local Entity = {}
```

The export annotation is for template tooling. LuaLS exposes the declaration
as a global for cross-file analysis, while the build script keeps normal
PICO-8 Lua output behavior.

## Constant Tables

Tables can be marked as compile-time constants using the `---@const` annotation:

```lua
---@const
local SCREEN = {
    WIDTH = 128,
    HEIGHT = 128,
}
```

During the build process, [`util/build.py`](util/build.py) flattens these tables into
individual scalar constants by joining their nested identifiers or index
using underscores as separators:

```lua
--[[$const]]
local SCREEN_WIDTH = 128
--[[$const]]
local SCREEN_HEIGHT = 128
```

All subsequent static references are rewritten accordingly. Nested tables and
expressions referencing previously declared constants are also supported.

The generated constants are marked with Shrinko8's `$const` hint to enable
compile-time constant inlining.

Before flattening, the build unrolls `for … in all(…)` over constant arrays.
Each item gets its own copy of the loop body. For table items, use static
field accesses so the build can resolve them to the corresponding constants.

```lua
---@const
local STARTS = {
    { X = 16, Y = 32 },
    { X = 48, Y = 32 },
}

for start in all(STARTS) do
    pset(start.X, start.Y, 7)
end
```

**!! WARNING !!**
The following operations are unsupported and may result in incorrect
or unexpected behavior:

- Accessing constant tables using dynamic indices.
- Passing constant tables or nested tables as arguments outside an unrolled
  `all()` loop header.
- Declaring identifiers that collide with generated constant names.
- Modifying constant table fields after their declaration.
- Shadowing constant table identifiers.
- Referencing constant tables before their declaration.
- Adding line comments (`--`) or block comments (`--[[...]]`) inside constant tables.

### Cartridge Customization

The cartridge's title, subtitle and label image can be customized through
[`cartridge/cartridge.ini`](cartridge/cartridge.ini):

```ini
[cartridge]
title = PICO-8 VS Code Template
subtitle = by keblischke
image = ./cartridge/cartridge.png
```

The following configuration options are available:

| Option     | Description                                                           |
| ---------- | --------------------------------------------------------------------- |
| `title`    | The title displayed on the cartridge.                                 |
| `subtitle` | The secondary text displayed below the title.                         |
| `image`    | The path to the cartridge's label image relative to the project root. |

These values are automatically applied by [`util/build.py`](util/build.py) during
postprocessing, after minification and before the final `.p8.png` cartridge is
generated.

**!! IMPORTANT !!**
The label image must be a PNG file with a resolution of 128 × 128 pixels.
Its colors are automatically mapped to the PICO-8 color palette.

To apply changes to the cartridge configuration, simply rebuild the project:

```sh
just build
```

No manual modification of the generated cartridge is required.

## PICO-8 and VS Code Support

This template provides PICO-8 support through both the Lua Language Server and a
custom LuaLS plugin.

### PICO-8 API definitions

LuaLS's addon manager supplies PICO-8 API, graphics, input, audio, map, memory,
and system definitions through the `pico8` addon. The workspace configuration
in [`.vscode/settings.json`](.vscode/settings.json) enables the addon manager
and loads the addon library from `${addons}/pico8/module/library`.
[`.luarc.json`](.luarc.json) references the same library.

The `pico8` addon may need to be installed manually. The LuaLS extension's
auto-enable behavior is still affected by bugs, so use the addon manager in VS
Code if the PICO-8 definitions are not available automatically.

LuaLS is configured for PICO-8's Lua 5.2 runtime while disabling runtime
features that are not available in PICO-8. PICO-8-specific symbols such as
`btn`, `circfill`, and `cls` are therefore recognized as game APIs instead of
ordinary Lua diagnostics.

### Custom LuaLS plugin

The LuaLS plugin in [`.vscode/lua/plugin.lua`](.vscode/lua/plugin.lua) handles
PICO-8-specific source syntax during static analysis:

- Converts `#include` directives into Lua-compatible placeholders without changing
  source files.
- Resolves `---@export` declarations across Lua modules.
- Processes `.lua` files under `src/` and PICO-8 `.p8` cartridges.
- Preserves source positions so diagnostics and navigation remain accurate.

The plugin affects LuaLS analysis only. It does not modify files on disk or replace
PICO-8's own cartridge assembly.

The workspace highlight configuration also makes `#include` lines visually distinct
in Lua and `.p8` files.

### Build and cartridge support

The build workflow does not use PICO-8 to assemble multiple source modules.
It prepares the source and cartridge explicitly:

1. `just build` synchronizes the locked uv environment.
2. `util/build.py` recursively resolves `#include` directives.
3. `util/build.py` removes Lua comments and whitespace-only lines while protecting
   comments and strings.
4. The result is written to `build/<project-name>.lua`.
5. `shrinko8` merges the prepared Lua into the `.p8` cartridge and writes a runnable
   `.p8.png` cartridge.

The resulting `.p8.png` can be opened by PICO-8 and exported or shared as a normal
PICO-8 cartridge.

## Development Workflow

A normal development loop is:

1. Edit Lua files under `src/` in VS Code.
2. Edit sprites, maps, sounds and music in the PICO-8 editor.
3. Run `just run` to assemble and minimize the cartridge, then test it in PICO-8.
4. Run `just check` to observe whether the cartridge size adheres to character and
   token limits.
5. Repeat until the game is ready.

## All commands

| Command          | Description                                                 |
| ---------------- | ----------------------------------------------------------- |
| `just build`     | Resolve source includes, build and minimize the cartridge   |
| `just run`       | Build and immediately run the cartridge in PICO-8           |
| `just pico`      | Open PICO-8 with `build/` as its root path                  |
| `just check`     | Report cartridge information and token counts               |
| `just update`    | Update Python dependencies                                  |
| `just clean`     | Remove gitignored files directories                         |

## Troubleshooting

- **`just`, `uv`, or `pico8` is not found.** Make sure the executable is on
  `PATH` in the terminal running the command. If the error occurs in VS Code,
  check `PATH` in its integrated terminal and open the folder containing
  `justfile` as the workspace root.
- **`Setup already completed.`** Use `just build` or `just run` for an existing
  project. The setup recipe is for fresh copies and reinitializes Git.
- **uv reports `Could not acquire lock` on a read-only filesystem.** If the
  error points to the uv cache, use a writable cache directory. On Linux, run
  `UV_CACHE_DIR="$(mktemp -d)" just build` for a temporary cache.
- **The build cannot open `build/<project-name>.p8`.** Check that the filename
  matches `name` in `justfile`. If `just clean` removed the source cartridge,
  restore it from a backup to recover its sprites, maps, sounds, and music.
- **An include is missing or reports `Circular include`.** Resolve each
  `#include` path relative to the file containing the directive. For a cycle,
  follow the paths listed in the error and remove the include that leads back
  to a file already in the chain.
- **The preprocessor reports `Invalid constant field`.** Use `NAME = value`
  for each entry in a `---@const` table. If the error text starts with a Lua
  comment, move the comment above `---@const` and rebuild.
- **Cartridge metadata or label loading fails.** Check that
  [`cartridge/cartridge.ini`](cartridge/cartridge.ini) has a `[cartridge]`
  section with `title`, `subtitle`, and `image` keys. Set `image` to a
  128 × 128 PNG using a path relative to the project root.
- **LuaLS flags PICO-8 functions such as `btn` or `cls` as undefined.** Open the
  LuaLS addon manager in VS Code and install and enable the `pico8` addon manually.
- **`just check` fails because the `.p8.png` is missing.** Run `just build`
  first. The check reads the generated cartridge.
