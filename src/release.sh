#!/bin/bash

cd "$(dirname "${BASH_SOURCE[0]}")"/.. || exit

[[ $# -eq 1 && "$1" =~ ^(patch|minor|major)$ ]] || {
    printf 'must provide one semver type\n'
    exit 1
}

read -rp "publish $1 release? [Y/n] " response
[[ -z "$response" || "$response" =~ ^[Yy]([Ee][Ss])?$ ]] || {
    printf 'cancelled\n'
    exit 0
}

./src/main.sh --skipunzip --nofetch || exit 1

git fetch origin --tags
prevtag=$(git describe --tags --abbrev=0 2>/dev/null || echo "v0.0.0")
newtag="v$(semver -i "$1" "$prevtag")"

git tag -a "$newtag" -m "$newtag"
git push origin "$newtag"