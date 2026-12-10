#!/usr/bin/env bash

set -euo pipefail

echo ''
echo 'Welcome to the PICO-8 project template!'
echo 'Please enter the following onboarding information to start the setup.'
echo ''

read -r -p "Project name: " name
read -r -p "Project description (optional): " description
read -r -p "Author name (optional): " author
read -r -p "Author email (optional): " email

echo ''

if [[ -z "$name" ]]; then
    echo "Project name must not be empty." >&2
    exit 1
fi

sed -i "s/^name = .*/name = \"$name\"/" pyproject.toml
sed -i "s/^name := .*/name := \"$name\"/" justfile

if [[ -n "$description" ]]; then
    sed -i "s/^description = .*/description = \"$description\"/" pyproject.toml
else
    sed -i '/^description = /d' pyproject.toml
fi

if [[ -n "$author" && -n "$email" ]]; then
    authors="{ name = \"$author\", email = \"$email\" }"
elif [[ -n "$author" ]]; then
    authors="{ name = \"$author\" }"
elif [[ -n "$email" ]]; then
    authors="{ email = \"$email\" }"
else
    authors=""
fi

if [[ -n "$authors" ]]; then
    sed -i "/^authors = \[/,/^\]/c\authors = [\n    $authors\n]" pyproject.toml
else
    sed -i '/^authors = \[/,/^\]/d' pyproject.toml
fi

mkdir build/
cat > "./build/$name.p8" <<EOF
pico-8 cartridge // http://www.pico-8.com
version 43

__lua__
#include $name.lua

__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

EOF

echo ''
echo 'Project configuration updated!'
echo ''
