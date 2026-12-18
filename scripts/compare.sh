#!/usr/bin/env bash
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for spec in 4.18.2 '^4.18.2' 4.22.3; do
  dir=$(mktemp -d "$tmp/run.XXXXXX")
  (
    cd "$dir"
    printf '{"private":true,"dependencies":{"express":"%s"}}\n' "$spec" >package.json
    echo "Permintaan: $spec"
    npm install --ignore-scripts --no-audit --no-fund
    npm ls express
    npm ls --all --parseable | wc -l
    npm audit || echo 'Periksa temuan audit atau pesan kesalahan jaringan di atas.'
  )
done
