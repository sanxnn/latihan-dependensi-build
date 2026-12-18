#!/usr/bin/env bash
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for n in 1 2; do
  npm ci --no-audit --no-fund
  node scripts/hash.js > "$tmp/hash$n"
  wc -l < "$tmp/hash$n"
  sha256sum "$tmp/hash$n"
done
diff -q "$tmp/hash1" "$tmp/hash2"
echo "IDENTIK: dua npm ci"
mkdir "$tmp/compare"
cp package.json package-lock.json "$tmp/compare/"
cp scripts/hash.js "$tmp/compare/hash.js"
cd "$tmp/compare"
npm install --no-audit --no-fund
node hash.js > "$tmp/hash3"
sha256sum "$tmp/hash3"
if diff -q "$tmp/hash1" "$tmp/hash3"; then echo "npm install juga identik"; else echo "npm install berbeda"; fi
