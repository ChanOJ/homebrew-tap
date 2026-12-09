#!/bin/bash
# Points Casks/sleep-steward.rb to a Sleep Steward release (the latest final one by default).
# Usage: scripts/bump.sh [version]
set -euo pipefail

repo=ChanOJ/SleepSteward
root=$(cd "$(dirname "$0")/.." && pwd)
cask="${root}/Casks/sleep-steward.rb"

version=${1:-}
if [[ -z "${version}" ]]
then
  version=$(gh release view --repo "${repo}" --json tagName --jq .tagName)
  version=${version#v}
fi
if [[ ! "${version}" =~ ^[0-9]+(\.[0-9]+)+$ ]]
then
  echo "not a final version: ${version}" >&2
  exit 1
fi

dir=$(mktemp -d)
trap 'rm -rf "${dir}"' EXIT
dmg="SleepSteward-${version}.dmg"
gh release download "v${version}" --repo "${repo}" --dir "${dir}" --pattern "${dmg}" --pattern "${dmg}.sha256"
# The downloaded file must match the checksum published with the release.
(cd "${dir}" && shasum -a 256 -c "${dmg}.sha256")
sha=$(shasum -a 256 "${dir}/${dmg}" | cut -d ' ' -f 1)

sed -i.bak \
  -e "s/^  version \".*\"/  version \"${version}\"/" \
  -e "s/^  sha256 \".*\"/  sha256 \"${sha}\"/" \
  "${cask}"
rm "${cask}.bak"
echo "sleep-steward ${version} ${sha}"
