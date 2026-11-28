#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Zoltán Gábor Molnár
# SPDX-License-Identifier: Apache-2.0
# Reconstructed procedure incorporating recovered settings; not the exact historical wrapper.
# Not executed while preparing this package. Uses only a preinstalled toolchain.
set -euo pipefail
umask 077

die() { printf '%s\n' "$*" >&2; exit 2; }
mode="${1:-}"
case "$mode" in
  build) memory=48G; prefix="RH BUILD"; exit_prefix="BUILD" ;;
  comparator) memory=72G; prefix="COMPARATOR"; exit_prefix="COMPARATOR" ;;
  *) die "Usage: bash reproduce-arm64.sh build|comparator (set WORKDIR, LEAN_BIN_DIR, RH_CPU_SET)" ;;
esac
: "${WORKDIR:?Set a directory for new experiment outputs}"
: "${LEAN_BIN_DIR:?Set the existing Lean 4.35.0 toolchain binary directory, not an elan shim}"
: "${RH_CPU_SET:?Set exactly eight comma-separated logical CPU IDs}"
for cmd in git python3 systemd-run taskset timeout nice date mktemp tee realpath; do
  command -v "$cmd" >/dev/null || die "Missing prerequisite: $cmd (nothing will be installed)"
done
if [[ "$mode" == comparator ]]; then
  command -v bwrap >/dev/null || die "Bubblewrap must already be installed"
fi
LEAN_BIN_DIR=$(realpath "$LEAN_BIN_DIR")
for exe in lean lake; do
  [[ -x "$LEAN_BIN_DIR/$exe" ]] || die "Missing installed executable: $exe"
  resolved=$(realpath "$LEAN_BIN_DIR/$exe")
  [[ "${resolved##*/}" != elan ]] || die "Use direct toolchain binaries, not elan shims"
done
export PATH="$LEAN_BIN_DIR:$PATH"
version=$("$LEAN_BIN_DIR/lean" --version)
case "$version" in
  *"version 4.35.0,"*|*"version 4.35.0 "*) ;;
  *) die "Expected Lean 4.35.0; got: $version" ;;
esac
export RH_CPU_SET
python3 - <<'PY'
import os, re
value = os.environ["RH_CPU_SET"]
if not re.fullmatch(r"\d+(,\d+){7}", value):
    raise SystemExit("RH_CPU_SET must contain eight comma-separated CPU IDs")
cpus = [int(x) for x in value.split(",")]
if len(set(cpus)) != 8:
    raise SystemExit("CPU IDs must be distinct")
if not hasattr(os, "sched_getaffinity") or not set(cpus) <= os.sched_getaffinity(0):
    raise SystemExit("Requested CPUs are not all available to this process")
PY
mkdir -p -- "$WORKDIR"
WORKDIR=$(realpath "$WORKDIR")
run_dir=$(mktemp -d "$WORKDIR/arm64-$mode.XXXXXXXX")
printf 'New private run directory: %s\n' "$run_dir"
revision=72fead102f663d5c7a407964a13dc0cf9d977207
git clone --no-checkout https://github.com/lsernau/grh-lean.git "$run_dir/source"
git -C "$run_dir/source" checkout --detach "$revision"
[[ $(git -C "$run_dir/source" rev-parse HEAD) == "$revision" ]] || die "Source pin mismatch"
cd "$run_dir/source/grh-compact"
{
  printf 'Procedure: reconstructed, not the historical wrapper\n'
  printf 'Lean: %s\n' "$version"
  "$LEAN_BIN_DIR/lake" --version
  printf 'Source commit: %s\n' "$revision"
  printf 'Eligible CPU IDs: %s\n' "$RH_CPU_SET"
  printf 'Configured memory ceiling: %s (not a measurement)\n' "$memory"
  printf 'MemorySwapMax=0; timeout=48h; nice=10\n'
  if [[ "$mode" == build ]]; then printf 'LEAN_NUM_THREADS=8; build flags: --fail-fast --no-ansi\n'; fi
  uname -srm
} > "$run_dir/environment.txt"

if [[ "$mode" == build ]]; then
  # Cache preparation is outside the source-build timing interval.
  systemd-run --user --scope -p MemoryMax=48G -p MemorySwapMax=0 \
    taskset -c "$RH_CPU_SET" "$LEAN_BIN_DIR/lake" exe cache get \
    > "$run_dir/cache-preparation.log" 2>&1
  command_args=(timeout 48h nice -n 10 env LEAN_NUM_THREADS=8 "$LEAN_BIN_DIR/lake" build --fail-fast --no-ansi)
else
  # Deliberately no cache preparation: the recorded retry compiled dependencies.
  command_args=(timeout 48h nice -n 10 "$LEAN_BIN_DIR/lake" comparator --paranoid)
fi

set +e
(
  printf '%s START: %s\n' "$prefix" "$(date -Iseconds)"
  systemd-run --user --scope -p "MemoryMax=$memory" -p MemorySwapMax=0 \
    taskset -c "$RH_CPU_SET" "${command_args[@]}"
  result=$?
  printf '%s END: %s\n' "$prefix" "$(date -Iseconds)"
  printf '%s EXIT CODE: %s\n' "$exit_prefix" "$result"
  exit "$result"
) 2>&1 | tee "$run_dir/$mode.log"
statuses=("${PIPESTATUS[@]}")
set -e
if [[ "${statuses[1]}" -ne 0 ]]; then
  die "Logging failed; retain the partial records and investigate"
fi
printf 'Keep raw records private until a publication sanitization review: %s\n' "$run_dir"
exit "${statuses[0]}"
