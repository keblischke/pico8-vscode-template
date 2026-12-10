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
    @echo 'Pull PICO-8 Lua-LSP extension...'
    @mkdir vendor/
    @git -C vendor/ clone https://github.com/Teajey/luacats-pico8.git

    @echo ''
    @echo 'Set up Python tooling...'
    @uv add shrinko

    @echo ''
    @echo 'Install VSCode extensions...'
    @code --install-extension sumneko.lua
    @code --install-extension fabiospampinato.vscode-highlight

    @echo ''
    @echo 'Initialize repository...'
    @rm -rf .git/
    @git init

    @echo ''
    @echo 'Build project...'
    @just build

    @echo ''
    @touch .setup_complete
    @echo 'Setup completed successfully!'

update:
    git -C vendor/luacats-pico8 pull
    uv sync --upgrade

check:
    uv run shrinko8 ./build/{{name}}.p8.png --count

pico:
    pico8 -root_path ./build/

clean:
    rm -rf .venv/ build/ vendor/
    find . -type d -name "__pycache__" -prune -exec rm -rf {} +
