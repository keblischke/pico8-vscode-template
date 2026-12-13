set tempdir := "."
export UV_CACHE_DIR := env("UV_CACHE_DIR", justfile_directory() / ".cache/uv")

name := "template"

[default]
[arg(
    "profile",
    long,
    pattern="debug|balanced|token|compressed",
    help="Run profile (default: balanced)",
)]
run profile="balanced": (build profile)
    pico8 -root_path ./build/ -run \
        "./build/{{
            if profile == "debug" { "" } else { "release/" }
        }}{{profile}}/{{name}}.p8.png"

[arg(
    "profile",
    long,
    pattern="debug|balanced|token|compressed",
    help="Build profile (default: balanced)",
)]
[arg("debug", long, value="true", help="Build the unminified Debug cartridge")]
[arg("all", long, value="true", help="Build all profiles")]
[script("sh", "-eu")]
build profile="balanced" debug="false" all="false":
    if [ "{{all}}" = true ]; then
        for profile in debug balanced token compressed; do
            just build --profile "$profile"
        done
        exit 0
    fi

    profile="{{profile}}"
    if [ "{{debug}}" = true ]; then
        profile=debug
    fi

    input="./build/{{name}}.p8"
    if [ ! -r "$input" ]; then
        printf 'Cannot read the source cartridge at %s. Restore it before building.\n' \
            "$input" >&2
        exit 1
    fi

    case "$profile" in
        debug)
            debug_source="./build/debug/{{name}}.lua"
            python3 ./util/preprocess/resolve_includes.py ./src/main.lua "$debug_source"
            exec uv run --frozen shrinko8 "$input" "./build/debug/{{name}}.p8.png" \
                --merge "$debug_source" lua --script ./util/build.py
            ;;
        balanced)
            set --
            ;;
        token)
            set -- --focus-tokens
            ;;
        compressed)
            set -- --focus-compressed
            ;;
    esac

    mkdir -p "./build/release/$profile"
    uv sync --frozen
    uv run shrinko8 "$input" "./build/release/$profile/{{name}}.p8.png" --minify-safe-only "$@" \
        --script ./util/build.py --script-args ./src/main.lua

setup:
    @test ! -f .setup_complete || (echo "Setup already completed." >&2; exit 1)

    @./util/onboarding.sh

    @echo ''
    @echo 'Setting up Python tools...'
    @uv add shrinko

    @echo ''
    @echo 'Installing VS Code extensions...'
    @code --install-extension sumneko.lua
    @code --install-extension fabiospampinato.vscode-highlight

    @echo ''
    @echo 'Initializing the Git repository...'
    @rm -rf .git/
    @git init

    @echo ''
    @echo 'Building the project...'
    @just build

    @echo ''
    @touch .setup_complete
    @echo 'Setup complete.'

update:
    uv sync --upgrade

[arg(
    "profile",
    long,
    pattern="debug|balanced|token|compressed",
    help="Check profile (default: balanced)",
)]
check profile="balanced":
    uv run shrinko8 --count \
        "./build/{{
            if profile == "debug" { "" } else { "release/" }
        }}{{profile}}/{{name}}.p8.png"

pico:
    pico8 -root_path ./build/

clean:
    rm -rf .venv/ build/debug/ build/release/
    find . -type d -name "__pycache__" -prune -exec rm -rf {} +
