#!/bin/bash

cd "$(dirname "${BASH_SOURCE[0]}")"/../.. || exit

prevtag=$(git describe --tags --abbrev=0 "${GITHUB_SHA}^" 2>/dev/null || true)

[[ -n "$prevtag" ]] && range="${prevtag}..${GITHUB_SHA}" || range="${GITHUB_SHA}"

git log "$range" --no-merges --pretty=format:'- %s'