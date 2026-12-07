#!/usr/bin/env bash
# Send biblatex-lncs.tar.gz (built by release.sh) to CTAN, see https://ctan.org/help/submit
#
#   CTAN_EMAIL=... ./ctan-upload.sh validate   # only check, nothing is submitted
#   CTAN_EMAIL=... ./ctan-upload.sh upload     # check and submit
set -euo pipefail

action=${1:-}
case $action in
  validate | upload) ;;
  *) echo "usage: $0 validate|upload" >&2; exit 2 ;;
esac
: "${CTAN_EMAIL:?set CTAN_EMAIL to the email address of the uploader}"

# \ProvidesFile{lncs.bbx}[2026/12/07 v0.8] -> "0.8 2026-12-07"
version=$(sed -n 's|^\\ProvidesFile{lncs\.bbx}\[\([0-9]*\)/\([0-9]*\)/\([0-9]*\) v\(.*\)\]$|\4 \1-\2-\3|p' lncs.bbx)
[[ -n $version ]] || { echo "no version found in lncs.bbx" >&2; exit 1; }

# a release tag has to name the version it contains
if [[ ${GITHUB_REF_TYPE:-} == tag && $GITHUB_REF_NAME != "${version%% *}" ]]; then
  echo "tag $GITHUB_REF_NAME does not match version ${version%% *} in lncs.bbx" >&2
  exit 1
fi

response=$(mktemp)
trap 'rm -f "$response"' EXIT

echo "$action: biblatex-lncs $version"
status=$(curl --silent --show-error --output "$response" --write-out '%{http_code}' \
  --form-string 'pkg=biblatex-lncs' \
  --form-string "version=$version" \
  --form-string 'update=true' \
  --form-string 'author=Merlin Humml' \
  --form-string 'uploader=Merlin Humml' \
  --form-string "email=$CTAN_EMAIL" \
  --form-string 'ctanPath=/macros/latex/contrib/biblatex-contrib/biblatex-lncs' \
  --form-string 'license=lppl1.3c' \
  --form-string 'summary=BibLaTeX style for Springer Lecture Notes in Computer Science' \
  --form-string 'description=<p>This is a BibLaTeX style for Springer Lecture Notes in Computer Science (LNCS). It extends the standard BibTeX model by an <tt>acronym</tt> entry.</p>' \
  --form-string 'topic=journalpub' \
  --form-string 'topic=biblatex' \
  --form-string 'repository=https://github.com/mgttlinger/biblatex-lncs' \
  --form-string 'bugtracker=https://github.com/mgttlinger/biblatex-lncs/issues' \
  --form 'file=@biblatex-lncs.tar.gz' \
  "${CTAN_API:-https://www.ctan.org/submit}/$action")

cat "$response"
echo
[[ $status == 200 ]] || { echo "CTAN answered with HTTP status $status" >&2; exit 1; }
