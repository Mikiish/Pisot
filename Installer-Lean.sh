#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"

version=$(sed -n 's|^leanprover/lean4:v||p' lean-toolchain)
if [[ $(uname -sm) != "Linux x86_64" || -z $version ]]; then
    echo "Installation prévue pour Linux x86_64 et une version publiée de Lean 4." >&2
    exit 1
fi

if [[ ! -e .lean ]]; then
    # Empreinte de l'archive Linux publiée par leanprover/lean4.
    sha256=47bf4bbd78f70c2e9670598ab7124d92b6efb7330ff33e5fbb4030f6fd72e4e4
    tmp=$(mktemp -d .lean-install.XXXXXXXX)
    trap 'rm -r -- "$tmp"' EXIT
    archive="lean-$version-linux.tar.zst"
    curl -fsSL --retry 3 -o "$tmp/$archive" \
        "https://github.com/leanprover/lean4/releases/download/v$version/$archive"
    echo "$sha256  $tmp/$archive" | sha256sum --check
    tar --zstd -xf "$tmp/$archive" -C "$tmp"
    mv -T "$tmp/lean-$version-linux" .lean
fi

if [[ ! -x .lean/bin/lake || ! -x .lean/bin/lean || $(.lean/bin/lean --short-version) != "$version" ]]; then
    echo "Le dossier .lean existant ne correspond pas à Lean $version. Vérifie-le avant de le remplacer." >&2
    exit 1
fi

export PATH="$PWD/.lean/bin:$PATH"
export MATHLIB_CACHE_DIR="$PWD/.lake/mathlib-cache"
lean --version
mapfile -t imports < <(awk '/^import Mathlib\./ {print $2}' src/Pisot.lean)
lake exe cache get "${imports[@]}"
lake build Pisot
