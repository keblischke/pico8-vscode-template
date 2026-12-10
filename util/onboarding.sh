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
#include template.lua

__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

__sfx__
0001000017050180501a0501b0501d0501d0701e0701e0701f0501f0501f0501f05012150121501215011150101500f1500e1500d1500c1500b1500b1502105020050200501f0501e0501e0501c0501b05019050

EOF

echo ''
echo 'Project configuration updated!'
echo ''
