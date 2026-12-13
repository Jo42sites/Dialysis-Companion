#!/bin/zsh
# Builds the public guide from the working tree and publishes it to the
# gh-pages branch, which GitHub Pages can serve without any workflow.
# Staff pages (records/admin) and server code are never included.
set -euo pipefail

repo_root="${0:a:h:h}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

cd "$repo_root"
cp ./*.html "$tmp"/
rm -f "$tmp/records.html" "$tmp/admin.html"
cp ./*.css "$tmp"/
rm -f "$tmp/records.css" "$tmp/admin.css"
cp ./*.js "$tmp"/
rm -f "$tmp/records.js" "$tmp/admin.js"
touch "$tmp/.nojekyll"

cd "$tmp"
git init -q
git checkout -q -b gh-pages
git add -A
git -c user.name="Dialysis Companion" -c user.email="noreply@localhost" \
  commit -q -m "Publish guide preview $(date -u +%Y-%m-%dT%H:%MZ)"
GIT_TERMINAL_PROMPT=0 git push --force "https://github.com/Jo42sites/Dialysis-Companion.git" gh-pages
echo "Published to https://jo42sites.github.io/Dialysis-Companion/"
