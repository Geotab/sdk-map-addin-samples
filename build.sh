#!/bin/sh
set -eu

rm -rf dist
mkdir -p dist

addins=$(find . -maxdepth 1 -mindepth 1 -type d ! -name '.git' ! -name 'dist' | sed 's|^\./||' | sort)

for addin in $addins
do
    if command -v zip >/dev/null 2>&1; then
        zip -rq "./dist/${addin}.zip" "$addin"
    elif command -v python3 >/dev/null 2>&1; then
        python3 -m zipfile -c "./dist/${addin}.zip" "$addin"
    else
        echo "Error: neither 'zip' nor 'python3' is installed." >&2
        exit 1
    fi
done