# PICO-8 VS Code Template

Develop PICO-8 games in VS Code with separate Lua source files and PICO-8
support in LuaLS. Build, minify, and run your cartridge with one command.

## Requirements

- [PICO-8](https://www.pico-8.com/) with the `pico8` executable available in `PATH`
- [Visual Studio Code](https://code.visualstudio.com/)
- [Git](https://git-scm.com/)
- [Just](https://github.com/casey/just) to run project commands
- [uv](https://docs.astral.sh/uv/) to manage Python and build dependencies

## Getting started

### 1. Create the project

Clone or download this repository and open its root folder in VS Code.

```sh
git clone <repository-url> <project-name>
cd <project-name>
code .
```

### 2. Run setup

```sh
just setup
```

Enter a project title and an artifact title. The project description, author
name, and email are optional.

Setup uses these details to configure a fresh copy of the template.

1. Writes the project metadata to `pyproject.toml`.
2. Sets `name` in `justfile` to the artifact title.
3. Writes `cartridge/cartridge.ini` and renames the existing source cartridge
   (initially `build/template.p8`) to `build/<artifact-title>.p8` if the name changes.
4. Installs the `shrinko` package through uv.
5. Installs the Lua and Todo Tree extensions for VS Code.
6. Reinitializes Git.
7. Runs `just build`.
8. Writes `.setup_complete` to prevent accidental reruns.

Remove `.setup_complete` to rerun setup.

### 3. Build and run

Build and run the selected cartridge in PICO-8 using the build directory as
the root. Balanced is the default.

```sh
just run
just run --profile debug
```

Use `just build` for Balanced or add one of these options to select a profile.

| Profile    | Option                 | Cartridge                                |
| ---------- | ---------------------- | ---------------------------------------- |
| Debug      | `--debug`              | `build/debug/<name>.p8.png`              |
| Balanced   | `--profile balanced`   | `build/release/balanced/<name>.p8.png`   |
| Token      | `--profile token`      | `build/release/token/<name>.p8.png`      |
| Compressed | `--profile compressed` | `build/release/compressed/<name>.p8.png` |

`--profile debug` is equivalent to `--debug`. Both also write
`build/debug/<name>.lua`.

Run `just build --all` to generate the Debug cartridge and all three release
cartridges in one command. The build options require Just 1.46.0 or later.

Debug resolves `#include` directives and combines the Lua source with the assets
from `build/<name>.p8`. The PNG uses the configured title, subtitle, and label.
The Debug cartridge preserves comments, formatting, and constant tables.

The three release profiles use safe minification. Token optimized prioritizes
token count, while Compression optimized prioritizes the compressed size of
the Lua code inside the cartridge.

Open PICO-8 with the build directory as its root.

```sh
just pico
```

### Check the cartridge size

```sh
just check
just check --profile debug
```

`just check` reads the Balanced cartridge by default. Use `--profile` to
check any of the four cartridges.

### Update dependencies

Update Python dependencies within the project's version constraints.

```sh
just update
```

Use the LuaLS addon manager in VS Code to install or update the PICO-8 addon.

### Clean the workspace

```sh
just clean
```

This removes `.venv`, the Debug and Release outputs, and Python bytecode caches.
The editable `build/<name>.p8` cartridge is preserved.

In VS Code, choose **Run PICO-8 (Balanced)** or the launch entry for another
profile. Each entry runs `just run --profile` from the workspace root.

## Project structure

```text
.
├── .github/
│   └── dependabot.yml          # Dependency update configuration
├── .vscode/
│   ├── lua/
│   │   ├── plugin.lua          # LuaLS PICO-8 source transformations
│   │   └── types/logger.lua    # LuaLS plugin logging types
│   ├── extensions.json         # Recommended VS Code extensions
│   ├── launch.json             # Build-and-run launch configuration
│   └── settings.json           # LuaLS, highlighting, and editor settings
├── .venv/                      # Generated local Python environment
├── build/
│   ├── template.p8             # Editable PICO-8 cartridge input
│   ├── debug/                  # unminified PICO-8 cartridge
│   └── release/                # minified PICO-8 cartridges
│       ├── balanced/
│       ├── compressed/
│       └── token/
├── cartridge/
│   ├── cartridge.ini           # Cartridge title, subtitle, and label path
│   └── cartridge.png           # 128 × 128 cartridge label image
├── src/
│   ├── components/             # Reusable entity behavior
│   ├── config/                 # Project and entity configuration
│   ├── constants/              # Shared immutable values
│   ├── containers/             # Entity container definitions
│   ├── managers/               # Cross-cutting game systems
│   └── types/                  # Shared LuaLS type definitions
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

Git ignores the local build and dependency directories.

## Source layout and includes

The build requires [`src/main.lua`](src/main.lua) as the entry point. All other
files in `src/` are optional and serve as a starting template. You can replace or
remove them once you update any `#include` directives and code that reference them.

Use `#include` to split Lua source across files.

```text
#include ./constants/screen.lua
#include ./components/transform.lua
```

[`util/build.py`](util/build.py) follows includes recursively and combines the
Lua source for `shrinko8`. Each path is relative to the file that contains the
directive.

Add `---@export` before a local declaration to make it visible to LuaLS across
files.

```lua
---@export
local Entity = {}
```

LuaLS treats the declaration as global during analysis. In the cartridge,
the declaration stays local.

## Constant tables

Mark a table with `---@const` to treat its fields as compile-time constants.

```lua
---@const
local SCREEN = {
    WIDTH = 128,
    HEIGHT = 128,
}
```

During the build, [`util/build.py`](util/build.py) flattens these tables into
scalar constants by joining nested identifiers and indices with underscores.

```lua
--[[$const]]
local SCREEN_WIDTH = 128
--[[$const]]
local SCREEN_HEIGHT = 128
```

The build rewrites later static references to use the generated constants.
It supports nested tables and expressions that reference earlier constants.
Shrinko8 uses the `$const` hint to inline the generated constants.

Before flattening the tables, the build unrolls `for … in all(…)` loops over
constant arrays by copying the loop body once per item. If an item is a table,
access its fields statically, as in `start.X` below.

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

Avoid these operations in constant tables.

- Accessing constant tables using dynamic indices.
- Passing constant tables or nested tables as arguments outside an unrolled
  `all()` loop header.
- Declaring identifiers that collide with generated constant names.
- Modifying constant table fields after their declaration.
- Shadowing constant table identifiers.
- Referencing constant tables before their declaration.
- Adding regular line comments (`--`) or block comments (`--[[...]]`) inside
  constant tables. Documentation comments (`---`) are supported.

### Customize the cartridge

Set the cartridge title, subtitle, and label image in
[`cartridge/cartridge.ini`](cartridge/cartridge.ini).

```ini
[cartridge]
title = PICO-8 VS Code Template
subtitle = by keblischke
image = ./cartridge/cartridge.png
```

| Option     | Description                                            |
| ---------- | ------------------------------------------------------ |
| `title`    | Title shown on the cartridge.                          |
| `subtitle` | Text shown below the title.                            |
| `image`    | Path to the label image, relative to the project root. |

Use a 128 × 128 PNG for the label. The build maps its colors to the PICO-8
palette and applies the metadata after minification. Rebuild to apply changes.

```sh
just build
```

## PICO-8 and VS Code support

### PICO-8 API definitions

The `pico8` addon provides definitions for PICO-8's graphics, input, audio, map,
memory, and system APIs. The workspace configuration
in [`.vscode/settings.json`](.vscode/settings.json) enables the addon manager
and loads the addon library from `${addons}/pico8/module/library`.
[`.luarc.json`](.luarc.json) references the same library.

If LuaLS cannot load the definitions automatically, install and enable the
`pico8` addon in VS Code.

The LuaLS configuration selects Lua 5.2 and disables runtime features that
PICO-8 lacks. The addon defines functions such as `btn`, `circfill`, and `cls`.

### Custom LuaLS plugin

The [LuaLS plugin](.vscode/lua/plugin.lua) analyzes `.lua` files under `src/`
and PICO-8 `.p8` cartridges. It converts `#include` directives to
Lua-compatible placeholders and resolves `---@export` declarations across
modules. It preserves source positions for diagnostics and navigation.

Todo Tree highlights `#include` directives in Lua and `.p8` files in gray and
hides them from its tree view.

### Cartridge build

1. `just build` synchronizes the locked uv environment.
2. `util/build.py` recursively resolves `#include` directives.
3. `util/build.py` unrolls constant loops, flattens constant tables, and passes
   the prepared Lua to `shrinko8`.
4. `shrinko8` minifies the Lua, applies metadata through `util/build.py`, and
   writes the runnable `.p8.png` cartridge.

You can open the resulting `.p8.png` in PICO-8 and export or share it like any
other PICO-8 cartridge.

## Development workflow

1. Edit Lua files under `src/` in VS Code.
2. Edit sprites, maps, sounds, and music in PICO-8.
3. Run `just run` to build, minify, and test the cartridge in PICO-8.
4. Run `just check` to review the character and token counts.
5. Repeat until the game is ready.

## All commands

| Command                            | Description                                   |
| ---------------------------------- | --------------------------------------------- |
| `just setup`                       | Set up a fresh copy of the template.          |
| `just build [--profile <profile>]` | Build a profile. Defaults to Balanced.        |
| `just build --debug`               | Build the unminified Debug cartridge.         |
| `just build --all`                 | Build all four profiles.                      |
| `just run [--profile <profile>]`   | Build and run a profile in PICO-8.            |
| `just pico`                        | Open PICO-8 with `build/` as its root.        |
| `just check [--profile <profile>]` | Report cartridge size for a profile.          |
| `just update`                      | Update Python dependencies.                   |
| `just clean`                       | Remove outputs, `.venv`, and bytecode caches. |

## Troubleshooting

- **`just`, `uv`, or `pico8` is not found.**

  Make sure the executable is on `PATH` in the terminal running the command.
  If the error occurs in VS Code, check `PATH` in its integrated terminal and open
  the folder containing `justfile` as the workspace root.

- **`Setup already completed.`**

  Use `just build` or `just run` for an existing project. The setup recipe
  is for fresh copies and reinitializes Git. If you want to repeat the setup,
  remove the `.setup_complete` file and run `just clean`.

- **uv reports `Could not acquire lock` on a read-only filesystem.**

  The Just recipes use `.cache/uv` by default. If you set `UV_CACHE_DIR`,
  make sure it points to a writable cache directory.

- **The build cannot open `build/<artifact-title>.p8`.**

  Check that the filename matches `name` in `justfile`. If the source cartridge
  is missing, restore it from a backup to recover its sprites, maps, sounds, and
  music.

- **The build reports a missing file or a `Circular include` error.**

  Check that each `#include` path is relative to the file that contains it. For a
  circular include, follow the paths in the error and remove the directive
  that points back to an earlier file in the chain.

- **The preprocessor reports `Invalid constant field`.**

  Check the field syntax. If the error starts with a regular Lua comment,
  move it above `---@const` and rebuild.

- **The build cannot load cartridge metadata or the label.**

  Check that [`cartridge/cartridge.ini`](cartridge/cartridge.ini) has a `[cartridge]`
  section with `title`, `subtitle`, and `image` keys. Set `image` to a
  128 × 128 PNG using a path relative to the project root.

- **LuaLS flags PICO-8 functions such as `btn` or `cls` as undefined.**

  Open the LuaLS addon manager in VS Code and install and enable the `pico8`
  addon manually.

- **`just check` fails because the `.p8.png` is missing.**

  Build the same profile first. For example, run `just build --profile token`
  before `just check --profile token`.
