#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Zoltán Gábor Molnár
# SPDX-License-Identifier: Apache-2.0
# Reconstructed cached-reuse procedure; not run during package preparation.
# This never runs Comparator or independently rechecks the complete RH proof.
set -euo pipefail
umask 077
die() { printf '%s\n' "$*" >&2; exit 2; }
: "${WORKDIR:?Set a directory for new experiment outputs}"
: "${LEAN_BIN_DIR:?Set the existing Lean 4.37.0-rc1 binary directory, not an elan shim}"
for cmd in git timeout date mktemp tee realpath; do
  command -v "$cmd" >/dev/null || die "Missing prerequisite: $cmd (nothing will be installed)"
done
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
package_root=$(CDPATH= cd -- "$script_dir/../.." && pwd)
demo="$package_root/dell-experiment/RH_Dell_Demo.lean"
[[ -f "$demo" ]] || die "Missing packaged demonstration"
LEAN_BIN_DIR=$(realpath "$LEAN_BIN_DIR")
for exe in lean lake; do
  [[ -x "$LEAN_BIN_DIR/$exe" ]] || die "Missing installed executable: $exe"
  resolved=$(realpath "$LEAN_BIN_DIR/$exe")
  [[ "${resolved##*/}" != elan ]] || die "Use direct toolchain binaries, not elan shims"
done
export PATH="$LEAN_BIN_DIR:$PATH"
version=$("$LEAN_BIN_DIR/lean" --version)
case "$version" in
  *"version 4.37.0-rc1,"*|*"version 4.37.0-rc1 "*) ;;
  *) die "Expected Lean 4.37.0-rc1; got: $version" ;;
esac
mkdir -p -- "$WORKDIR"
WORKDIR=$(realpath "$WORKDIR")
run_dir=$(mktemp -d "$WORKDIR/dell-reuse.XXXXXXXX")
printf 'New private run directory: %s\n' "$run_dir"
revision=7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc
git clone --no-checkout https://github.com/leanprover-community/riemann-hypothesis.git "$run_dir/source"
git -C "$run_dir/source" checkout --detach "$revision"
[[ $(git -C "$run_dir/source" rev-parse HEAD) == "$revision" ]] || die "Source pin mismatch"
cd "$run_dir/source"
{
  printf 'Procedure: reconstructed cached-reuse demonstration\n'
  printf 'Lean: %s\n' "$version"
  "$LEAN_BIN_DIR/lake" --version
  printf 'Source commit: %s\n' "$revision"
  uname -srm
} > "$run_dir/environment.txt"
"$LEAN_BIN_DIR/lake" exe cache get > "$run_dir/cache-preparation.log" 2>&1
"$LEAN_BIN_DIR/lake" build --no-build > "$run_dir/no-build.log" 2>&1
[[ ! -e RH_Dell_Demo.lean ]] || die "Refusing to overwrite a demonstration file"
cp -- "$demo" RH_Dell_Demo.lean

set +e
(
  printf 'DELL REUSE START: %s\n' "$(date -Iseconds)"
  TIMEFORMAT=$'real %3R\nuser %3U\nsys %3S'
  time timeout 15m lake env lean RH_Dell_Demo.lean
  result=$?
  printf 'DELL REUSE END: %s\n' "$(date -Iseconds)"
  printf 'DELL REUSE EXIT CODE: %s\n' "$result"
  exit "$result"
) 2>&1 | tee "$run_dir/theorem-reuse.log"
statuses=("${PIPESTATUS[@]}")
set -e
if [[ "${statuses[1]}" -ne 0 ]]; then
  die "Logging failed; retain the partial records and investigate"
fi
printf 'Keep raw records private until a publication sanitization review: %s\n' "$run_dir"
exit "${statuses[0]}"
