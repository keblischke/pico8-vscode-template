#!/usr/bin/env bash

set -euo pipefail

echo ''
echo 'Welcome to the PICO-8 project template!'
echo 'Enter your project details.'
echo ''

read -r -p "Project title: " project_title
read -r -p "Artifact title: " artifact_title
read -r -p "Project description (optional): " description
read -r -p "Author name (optional): " author
read -r -p "Author email (optional): " email

echo ''

if [[ -z "$project_title" ]]; then
    echo "Project title must not be empty." >&2
    exit 1
fi

if [[ -z "$artifact_title" ]]; then
    echo "Artifact title must not be empty." >&2
    exit 1
fi

if [[ ! "$artifact_title" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
    echo "Use lowercase letters and digits in the artifact title. Separate groups with a single hyphen." >&2
    exit 1
fi

current_name=$(sed -n 's/^name := "\([a-z0-9-][a-z0-9-]*\)"$/\1/p' justfile)
source_cartridge="./build/$current_name.p8"
target_cartridge="./build/$artifact_title.p8"

if [[ -z "$current_name" || ! -f "$source_cartridge" ]]; then
    echo "Cannot find the source cartridge for the name in justfile: $source_cartridge" >&2
    exit 1
fi

if [[ "$source_cartridge" != "$target_cartridge" ]]; then
    if [[ -e "$target_cartridge" || -L "$target_cartridge" ]]; then
        echo "Cartridge already exists: $target_cartridge" >&2
        exit 1
    fi
    mv -T -- "$source_cartridge" "$target_cartridge"
fi

sed -i "s/^name = .*/name = \"$artifact_title\"/" pyproject.toml
sed -i "s/^name := .*/name := \"$artifact_title\"/" justfile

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

mkdir -p cartridge/

if [[ -n "$author" ]]; then
    subtitle="by $author"
else
    subtitle=""
fi

cat > "./cartridge/cartridge.ini" <<EOF
title = $project_title
subtitle = $subtitle
image = ./cartridge/cartridge.png
EOF

echo ''
echo 'Project configuration updated.'
echo ''
