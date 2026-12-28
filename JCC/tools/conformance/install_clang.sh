#!/bin/bash
# install_clang.sh [DIR]: puts clang 20.1.8, the version we match, in DIR (default /opt/clang20): about 700 MB, from
# LLVM's release for Linux x86-64. Does nothing where it is there already.
set -euo pipefail
version=20.1.8
dir=${1:-/opt/clang20}
if "$dir/bin/clang" --version 2>/dev/null | grep -q "version $version"; then echo "clang $version is in $dir"; exit 0; fi
if [ -e "$dir" ]; then echo "$dir exists and has no clang $version: remove it or name another folder" >&2; exit 1; fi
new=$(mktemp -d "$dir.XXXX")
trap 'rm -rf "$new"' EXIT
curl -sSfL --retry 3 "https://github.com/llvm/llvm-project/releases/download/llvmorg-$version/LLVM-$version-Linux-X64.tar.xz" |
  tar -xJ -C "$new" --strip-components=1 --wildcards \
    '*/bin/clang' '*/bin/clang++' '*/bin/clang-[0-9]*' '*/bin/clang-cl' '*/bin/llvm-link' '*/bin/opt' '*/bin/llc' '*/lib/clang/*'
chmod 755 "$new"
mv "$new" "$dir"
trap - EXIT
"$dir/bin/clang" --version | head -1
