# Reproducibility appendix

Prepared 2026-11-27; quantitative extraction note added 2026-11-28. Companion to [REPORT.md](../paper/REPORT.md). This review did not run Lean, Comparator, cache preparation, or any reproduction procedure.

## 1. Portable layout and evidence

The package uses relative paths: public logs are under [evidence/](../evidence/), configuration and procedures under this directory, and the cached-reuse example under [dell-experiment/](../dell-experiment/). The original execution locations are deliberately not published.

Two log copies were sanitized by replacing only the transient scope and invocation identifiers on line 2. Line numbers are unchanged. Public hashes are in [evidence/SHA256SUMS](../evidence/SHA256SUMS). The cache log is unchanged and is now identified by the recovered record as Dell cache preparation; its exit status comes from a separate terminal excerpt. Private originals and audit documents are retained separately.

## 2. Source and dependency pins

| Component | Revision |
|---|---|
| Compact source repository | [lsernau/grh-lean](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207) |
| Source commit | `72fead102f663d5c7a407964a13dc0cf9d977207` |
| Project subdirectory | `grh-compact` |
| Lean toolchain | `leanprover/lean4:v4.35.0` |
| mathlib | `56a005855ea17e0b0958f73ec801ae140b0a1679` |
| plausible | `dfa4f38190d07c37e315953e08b90fe2d95b3c24` |
| LeanSearchClient | `d6b4c7be5be75ec4917c873ac50c756dc1436372` |
| importGraph | `a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93` |
| proofwidgets | `df72b022e558978a1c50264cfc4d7fec86fa8e04` |
| aesop | `4a174c490d8707121c4a9290800489f105d85e07` |
| Qq | `dce0ad79c486cb1fb504af04f953c3466b0c6db8` |
| batteries | `66e469188fe07963e5cf666c7d4433f45b8131c5` |
| Cli | `c24fe6078c630e89b489bffe59b3e20ac30d12c8` |

The inspected checkout is clean. These are the committed pins in `lean-toolchain`, `lakefile.toml`, and `lake-manifest.json`; they are not hashes of the executables that ran. The recovered record supplies post-experiment Ubuntu/kernel/architecture, Lean/Lake/Bubblewrap identities and the current Lean executable hash, together with preserved-checkout/configuration comparisons. The [recovered inventory](../evidence/RECOVERED_EVIDENCE.md) records these separately from historical execution settings; no complete contemporaneous executable manifest is available.

The Lake file specifies:

```toml
name = "GRH"
srcDir = "src"
defaultTargets = ["Lib", "New", "Main"]
moreLeanArgs = ["--tstack=400000"]

[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false
maxSynthPendingDepth = 3
pp.unicode.fun = true
maxHeartbeats = 4000000
```

It requires the pinned Mathlib Git revision. `Lib` and `New` use globs `Lib.+` and `New.+`; `Main` has roots `Statements` and `Main`; the separate `Challenge` library sets `srcDir = ".."`. Preserve the committed configuration rather than rebuilding it from this excerpt.

### Comparator configuration, verbatim

```json
{
  "challenge_module": "Challenge",
  "solution_module": "Main",
  "theorem_names": [
    "riemannHypothesis",
    "riemannZeta_eq_zero_re",
    "LFunction_ne_zero_of_half_lt_re",
    "LFunction_eq_zero_re",
    "LFunction_eq_zero_re_of_isPrimitive"
  ],
  "definition_names": [],
  "permitted_axioms": [
    "propext",
    "Quot.sound",
    "Classical.choice"
  ],
  "enable_nanoda": true
}
```


## 3. Formal interface

The five targets and three permitted axioms are preserved in the unmodified [comparator.json](comparator.json). The solution is Main and the challenge is Challenge. The source interfaces are linked at the exact source revision:

- [Challenge.lean](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/Challenge.lean)
- [src/Main.lean](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Main.lean)
- [src/Statements.lean](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Statements.lean)

The mathematical scope is RH and GRH for Dirichlet L-functions. Challenge placeholders are not admitted solution axioms. The copied configuration and Lake excerpt retain upstream attribution; see [LICENSE-NOTES.md](../LICENSE-NOTES.md).

## 4. Reconstructed reproduction procedures

The recovered execution record specifies the source-build command and wrapper settings, and the Comparator command and execution context. Exact private shell wrappers are not reproduced. The scripts are **reconstructed procedures incorporating those settings**, not historical transcripts, and were not executed in this review.

| Setting | Source build | Comparator |
|---|---|---|
| Logical CPUs | 0–7 | 0–7 |
| MemoryMax | 48G | 72G |
| MemorySwapMax | 0 | 0 |
| Timeout / nice priority | 48 hours / 10 | 48 hours / 10 |
| Core command | `lake build --fail-fast --no-ansi` | `lake comparator --paranoid` |
| LEAN_NUM_THREADS | 8 | Not separately specified |
| Context | systemd user scope; tee and PIPESTATUS | Separate clean checkout; Bubblewrap; persistent tmux |

[scripts/reproduce-arm64.sh](scripts/reproduce-arm64.sh) implements build and comparator modes. Both require an already installed Lean 4.35.0 toolchain, Linux systemd user scopes, taskset, timeout, nice, Git, and Python; Comparator also requires functioning Bubblewrap permissions. The recovered Spark used Bubblewrap 0.9.0 with an Ubuntu AppArmor profile. No AppArmor or service policy is modified by the scripts.

Set WORKDIR to a new-output parent, LEAN_BIN_DIR directly to the installed toolchain binaries, and RH_CPU_SET to eight distinct eligible logical CPU IDs. To reproduce the recorded CPU selection, use:

```sh
export RH_CPU_SET=0,1,2,3,4,5,6,7
bash reproducibility/scripts/reproduce-arm64.sh build
# Run the following separately, inside a persistent tmux session:
bash reproducibility/scripts/reproduce-arm64.sh comparator
```

Each mode creates a fresh checkout and output directory. Build mode obtains Mathlib artifacts before timing the project build. Comparator mode omits cache preparation, reflecting the retry's logged dependency compilation. The [resource note](RESOURCE_CONTROLS.md) describes the limits and prerequisites. Future raw logs require privacy review before publication.

[scripts/reproduce-dell.sh](scripts/reproduce-dell.sh) uses the preinstalled Lean 4.37.0-rc1 toolchain, pins the community checkout, prepares caches, checks no-build status, and then times the packaged demonstration. It performs theorem reuse, not full proof verification.

The upstream PrintAxioms script is available separately; no local output from it was supplied or produced here. The Comparator whitelist audit is described at its actual recorded scope.

## 5. Recorded outputs and timing arithmetic

Build-log boundaries and terminal output:

```text
RH BUILD START: 2026-11-26T22:53:09+01:00
...
✔ [9840/9843] Built New.Main (7.1s)
✔ [9842/9843] Built Main (2.5s)
Build completed successfully (9843 jobs).
RH BUILD END: 2026-11-26T23:41:53+01:00
BUILD EXIT CODE: 0
```

The ellipsis denotes omitted log content. The interval is 2,924 seconds. The complete log contains 794 local project module build entries; the total of 9,843 includes satisfied dependency and other Lake jobs.

Comparator first records a successful challenge build with 9,056 jobs, its export, then a successful Main build with 9,841 jobs and its export. The kernel milestones, with intermediate lean4lean diagnostics omitted, are:

```text
COMPARATOR START: 2026-11-27T01:35:59+01:00
...
Running nanoda kernel on solution
nanoda kernel accepts the solution
Running Lean paranoid kernel on solution
Lean paranoid kernel accepts the solution
Running lean4lean kernel on solution
...
checked 204580 declarations
lean4lean kernel accepts the solution
Running nanoda kernel on solution
nanoda kernel accepts the solution
Running con-leche kernel on solution
con-leche: accepted 204583 declarations (--verified)
con-leche kernel accepts the solution
Running con-ron kernel on solution
con-ron: accepted 204583 declarations (--verified)
con-ron kernel accepts the solution
Running Lean default kernel on solution
Lean default kernel accepts the solution
Your solution is okay!
COMPARATOR END: 2026-11-27T05:23:14+01:00
COMPARATOR EXIT CODE: 0
```

The interval is 13,635 seconds. No per-stage wall-clock timestamps are available. Values in lean4lean's individual diagnostic lines are not treated as stage runtimes. Statement matching and axiom-audit success are inferred from the final verdict under the version/configuration assumptions described in EVIDENCE.md, not from an invented success message.

### Lightweight audit commands

From the package root, the following inspect public evidence only and do not execute Lean. Set `SOURCE_CHECKOUT` to a separate copy of the pinned upstream repository for the Git commands:

```sh
git --no-optional-locks -C "$SOURCE_CHECKOUT" rev-parse HEAD
git --no-optional-locks -C "$SOURCE_CHECKOUT" status --short
sha256sum evidence/rh-build.log evidence/comparator-retry.log evidence/cache-download.log
```

Timing and build-entry extraction can be repeated without modifying any file:

```python
from pathlib import Path
from datetime import datetime
from collections import Counter
import re

root = Path("evidence")
for filename in ("rh-build.log", "comparator-retry.log"):
    text = (root / filename).read_text()
    stamps = re.findall(r"(?:START|END): (\S+)", text)
    assert len(stamps) == 2
    elapsed = datetime.fromisoformat(stamps[1]) - datetime.fromisoformat(stamps[0])
    entries = re.findall(r"\[\d+/\d+\] (Built|Replayed) (\S+)", text)
    counts = Counter((kind, module.split(".")[0]) for kind, module in entries)
    print(filename, stamps, int(elapsed.total_seconds()), dict(counts))
```

Public log hashes and line references are in [EVIDENCE.md](../evidence/EVIDENCE.md). The source-file hashes below refer to the inspected upstream files, most of which are linked rather than redistributed.

### Quantitative extraction used by the summary

The manuscript's counts can be inspected without executing any Lean program:

```python
from pathlib import Path
import json, re

lines = Path("evidence/comparator-retry.log").read_text().splitlines()
pattern = re.compile(r"\[\d+/\d+\] Built Mathlib(?:\.|\s)")
records = [(i, line) for i, line in enumerate(lines, 1) if pattern.search(line)]
config = json.loads(Path("reproducibility/comparator.json").read_text())
print("Theorem targets:", len(config["theorem_names"]))  # 5
print("Mathlib Built records:", len(records))           # 8625, no deduplication
print("First/last matching lines:", records[0][0], records[-1][0])  # 217, 9062
for i, line in enumerate(lines, 1):
    if ("checked 204580 declarations" in line
        or "accepted 204583 declarations" in line
        or "kernel accepts the solution" in line):
        print(i, line)
```

See [Notable quantitative observations](../evidence/EVIDENCE.md#notable-quantitative-observations) for precise line references and the distinction between theorem targets, source modules, compilation records, and checker-specific declaration counts. The three-declaration difference is retained without an explanation. The Dell reuse time belongs to a different edition/toolchain and workload; it is not a hardware comparison.

## 6. Source-file integrity values

Paths below are relative to the inspected `grh-lean/` root; all hashes are SHA-256.

| File | SHA-256 |
|---|---|
| `README.md` | `64013d96486fb6b91793cfb522f9ab0b221ed8c81e96690a4f4c41ca5b8a7851` |
| `grh-compact/README.md` | `e320685858acc707ed8c577ac151707f1202295e55c3f3d625f0f4d0fca5c635` |
| `grh-compact/lean-toolchain` | `ca5f1f601d34c49079e38d7e7041eb0f2a9c227fbc1df0f404820069a052330c` |
| `grh-compact/lakefile.toml` | `f36c58efd8ff5e936868990c4ce23598d84dd3c2acf0cd1c64423fcd888c6010` |
| `grh-compact/lake-manifest.json` | `1390a02c1729c30db51ee0b19ea7199a129ed899ac571a48956da719573590ae` |
| `grh-compact/comparator.json` | `af227d4d6a09bd1449d297a745a7a28d1ecd22ecf85ec62deb2825bd0f164304` |
| `grh-compact/Challenge.lean` | `b729a3ccbc3290cf9d9356d8dd8009ad19b5bad10bb50d5a4711ff3d5133b055` |
| `grh-compact/src/Main.lean` | `e831c518e29e2f1bc06965cda6fed7a8ea77740915c64fdbb96639126ff1c013` |
| `grh-compact/src/Statements.lean` | `79ef7ca776e42abe1f46caee13ea09bd19f1e2d0b1620d8d5d200258f33b47bf` |


## 7. Dell reuse record

The recovered historical command is:

```sh
time timeout 15m lake env lean RH_Dell_Demo.lean
```

The [demonstration](../dell-experiment/RH_Dell_Demo.lean) now includes the supplied original comments. Its SHA-256 `75e1ad40c7c725503ae2318d8c56a8419a7d2826feb5295136c8a0ef574fe06b` matches the recovered preserved-source hash. The repository inspection reports community revision `7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc` and Lean 4.37.0-rc1.

The [cache log](../evidence/cache-download.log) is identified as Dell evidence and records 802 modules through arrival at the no-build check. The separate terminal excerpt records `CACHE EXIT CODE: 0`; it has not been appended to the log. The [query output](../dell-experiment/theorem-output.txt) and [result record](../dell-experiment/result.json) retain the supplied 28.319 s and exit 0. Full terminal capture and start/end timestamps were not supplied. See [Dell provenance](../dell-experiment/README.md).

## 8. Trust and scope

The source build freshly checks the project's declarations while importing dependencies already available in compiled form. Precompiled Mathlib use is recovered from the execution record; the build log records the project modules actually compiled. Cached import does not independently replay the proofs within every imported `.olean`.

The Comparator log supplies stronger evidence: it builds the challenge and solution, exports the target environment, and records acceptance by all listed checkers. Interpretation of the positive verdict additionally relies on the matching and axiom-audit implementation, source/configuration attribution, and executable provenance. Recovered post-execution checks strengthen the source/configuration association without supplying historical attestation. The checkers validate the exported dependency environment; no separate local every-module replay or independent con-leche/con-ron statement-comparison run is claimed.

The whitelist consists of standard Lean axioms `propext`, `Quot.sound`, and `Classical.choice`. Logical validity relative to these foundations, interpretation of the formal statement as RH/Dirichlet GRH, and a human mathematical understanding of the argument are distinct. No complete cross-version identity of proof environments or byte identity with other researchers' exports was established.

The 48 GiB and 72 GiB figures are recovered configuration limits, not measured peaks. This record documents successful verification; no unrelated benchmark measurements are required.
