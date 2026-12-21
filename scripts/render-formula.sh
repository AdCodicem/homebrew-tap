#!/usr/bin/env bash
# Writes Formula/adpdf.rb on stdout for the release whose files <dir> holds: the macOS Arm64 and Linux x64 executables
# and the four notices the release attaches beside them, already checked against its attestation, and assets.tsv,
# their download URLs (select-release.sh). Each URL is pinned to the SHA-256 of the file checked.
#
# Usage: render-formula.sh <dir> <version>
set -euo pipefail
# A failure inside $(...) stops the run too, not only the substitution.
shopt -s inherit_errexit

dir="${1:?directory required}"
version="${2:?version required}"

url() {
  local found
  found="$(awk -F '\t' -v name="$1" '$1 == name { print $2 }' "$dir/assets.tsv")"
  [[ "$found" =~ ^https://github\.com/AdCodicem/AdCodicem\.Pdf/releases/download/[^[:space:]\"]+$ ]] ||
    { echo "::error::No usable download URL for $1 ('$found')." >&2; exit 1; }
  echo "$found"
}

digest() {
  [[ -s "$dir/$1" ]] || { echo "::error::$dir/$1 is missing or empty." >&2; exit 1; }
  sha256sum "$dir/$1" | cut -d ' ' -f 1
}

block() {
  local indent="$1" name="$2" address sum
  address="$(url "$name")"
  sum="$(digest "$name")"
  printf '%surl "%s"\n%ssha256 "%s"\n' "$indent" "$address" "$indent" "$sum"
}

# Each in a variable of its own first: a here-document would print what a failed substitution left empty.
macos="$(block '    ' "adpdf-$version-osx-arm64")"
linux="$(block '    ' "adpdf-$version-linux-x64")"
resources=""
for notice in NOTICE LICENSE-arlington-pdf-model LICENSE-dotnet.txt THIRD-PARTY-NOTICES-dotnet.txt; do
  lines="$(block '    ' "$notice")"
  resources+="$(printf '\n  resource "%s" do\n%s\n  end' "$notice" "$lines")"
done

cat <<RUBY
# Written by the update workflow (.github/workflows/update.yml) from AdCodicem.Pdf's release of adpdf
# $version: every file it names was checked against the build provenance attestation of that release.
# A change made here by hand is overwritten by the next release.
class Adpdf < Formula
  desc "Read, validate, repair, merge and split PDF documents"
  homepage "https://adcodicem.github.io/AdCodicem.Pdf/"
  version "$version"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

$macos
  end

  on_linux do
    depends_on arch: :x86_64

$linux
  end
$resources
RUBY

cat <<'RUBY'

  def install
    bin.install (OS.mac? ? "adpdf-#{version}-osx-arm64" : "adpdf-#{version}-linux-x64") => "adpdf"
    resources.each { |notice| notice.stage { prefix.install notice.name } }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adpdf --version")
  end
end
RUBY
