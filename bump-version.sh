#!/usr/bin/env bash
# Set version and date in the \ProvidesFile lines, e.g. ./bump-version.sh 0.9
set -euo pipefail
cd "$(dirname "$0")"

version=${1:-}
[[ $# == 1 && $version =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "usage: $0 <version>, e.g. 0.9" >&2; exit 2; }
today=$(date +%Y/%m/%d)

for file in lncs.bbx lncs.cbx; do
  line="\\ProvidesFile{$file}[$today v$version]"
  sed -i.bak "s|^\\\\ProvidesFile{$file}.*|\\\\ProvidesFile{$file}[$today v$version]|" "$file"
  rm "$file.bak"
  grep -qxF "$line" "$file" || { echo "no \\ProvidesFile line found in $file" >&2; exit 1; }
  echo "$file: $today v$version"
done
