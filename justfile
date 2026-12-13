name := "template"

run: build
    pico8 -root_path ./build/ -run ./build/{{name}}.p8.png

build:
    uv sync --frozen
    uv run shrinko8 ./build/{{name}}.p8 ./build/{{name}}.p8.png --minify-safe-only \
        --script ./util/build.py --script-args ./src/main.lua
    @just check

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

check:
    uv run shrinko8 ./build/{{name}}.p8.png --count

pico:
    pico8 -root_path ./build/

clean:
    rm -rf .venv/ build/
    find . -type d -name "__pycache__" -prune -exec rm -rf {} +
