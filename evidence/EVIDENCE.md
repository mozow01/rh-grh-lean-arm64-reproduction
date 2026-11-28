# Evidence inventory

Review date: 2026-11-27; quantitative editorial audit: 2026-11-28. This is a retrospective audit of supplied records, not a new proof-checking run.

## 1. Evidence classes, provenance, and publication copies

**O — observed:** files, metadata, and hashes directly inspected in this audit. **D — derived:** arithmetic/counting on those files. **C — configuration:** a setting, not consumption. **T — terminal:** recovered contemporaneous terminal information supplied by the author. **R — recovered inspection:** supplied results of post-experiment machine inspection. **A — author context:** other author-supplied details. **P — published:** primary-source results. **I — inference:** conclusions with stated assumptions.

A clean pinned source checkout and the successful build/Comparator logs were inspected locally. The recovered records now connect the log copies to the original Spark logs through matching SHA-256 values, confirm preserved working-copy revisions/configurations after execution, and identify the Dell cache log. Original logs, prior publication versions, and internal audit material remain unchanged privately. [RECOVERED_EVIDENCE.md](RECOVERED_EVIDENCE.md) distinguishes supplied terminal excerpts and reported remote observations from checks performed here; no separate ADDITIONAL_EVIDENCE.txt or complete raw terminal capture was available.

The public logs below preserve all verification messages and line ordering. On line 2 of each main log, the transient systemd scope and invocation identifier were deterministically replaced by placeholders. No other bytes changed. The cache fragment required no redaction. The private audit retains the rules and original-to-public integrity record; no reverse mapping to private identifiers is published. The main public logs are **not byte-identical to the originals**.

| ID | Public item | Scope |
|---|---|---|
| B | [rh-build.log](rh-build.log) | Complete supplied successful build log, with execution identifiers redacted |
| C | [comparator-retry.log](comparator-retry.log) | Complete supplied successful Comparator log, with execution identifiers redacted |
| K | [cache-download.log](cache-download.log) | Inspected Dell cache-preparation log, unchanged; final status supplied separately in T |
| S | Pinned upstream source checkout, not redistributed | Git identity, configuration, interfaces, and source inventory inspected |
| T/R | [Recovered evidence](RECOVERED_EVIDENCE.md) | Execution settings, original-log comparisons, preserved-source/software inspection, and Dell records |
| Missing | Complete historical executable manifest, local proof exports, full Dell terminal capture, interrupted log | Not supplied; recovered excerpts and preserved-checkout inspection results are available |

All log references below are one-based lines in the published files. Redaction did not shift line numbers.

### Published log hashes

| File | Lines | Published bytes | SHA-256 of public file |
|---|---:|---:|---|
| `rh-build.log` | 2,799 | 185,831 | `fcb6fd8c7edc645d50767ca84de17393f8acce36aa3521d9fc1641aec58568dd` |
| `comparator-retry.log` | 12,000 | 818,460 | `c183087d0d68c7fa4f94f7f9a4ed53677ecbd546ca1271ce23a1ad9cdc979c88` |
| `cache-download.log` | 15 | 846 | `932034526d86bff436bd898cf6b2e4d44259b7315745448584aa9faa0f5afd41` |

[SHA256SUMS](SHA256SUMS) covers all files in this evidence directory except itself, with paths relative to the repository root. Run `sha256sum --check evidence/SHA256SUMS` from that root. Its hashes refer to the published versions, not the private originals. Checksums identify files; they do not authenticate the historical execution.

### Original-log agreement

| Original preserved log | SHA-256 recomputed on the inspected private copy (O) |
|---|---|
| rh-build.log | `a11364f955bbeaa27668517bf489e88b8313d0213445fde3233a21928d387fee` |
| comparator-retry.log | `9e001df86e1d7319b780e412538b8fd61be517e08dc4f84506dc1972cade93e3` |

The recovered post-experiment checks report these same values on the original Spark and corresponding Dell copies (R). Byte-for-byte agreement between the preserved originals and inspected copies is established through the SHA-256 comparison (O/R/I). The two public main-log hashes above differ because of documented redaction. Hash agreement does not establish the entire historical execution environment.

## 2. Source identity and configuration

`git --no-optional-locks rev-parse HEAD` returned `72fead102f663d5c7a407964a13dc0cf9d977207`. Git status was clean, and `git diff --name-only HEAD --` reported no tracked differences. The origin URL is `https://github.com/lsernau/grh-lean.git`. Git records Luke Sernau as commit author and committer, with timestamp `2026-11-25T12:38:07-08:00` (O: repository metadata). The recovered inspection reports the same commit in both preserved Spark working directories and successful cmp equality of their comparator.json files (R). Their configuration hash, `af227d4d6a09bd1449d297a745a7a28d1ecd22ecf85ec62deb2825bd0f164304`, agrees with the inspected and publicly packaged configuration (O). This is post-execution confirmation, not contemporaneous attestation of execution-time contents.

Paths in this table are relative to S.

| Item | Verified value | Source |
|---|---|---|
| Compact project directory | `grh-compact/` | S |
| Lean toolchain | `leanprover/lean4:v4.35.0` | `grh-compact/lean-toolchain:1` |
| Required Mathlib commit | `56a005855ea17e0b0958f73ec801ae140b0a1679` | `lakefile.toml:13–16`; `lake-manifest.json:6–15`, both inside `grh-compact/`; C:4–5 independently logs this dependency revision |
| Source directory / default targets | `src`; `Lib`, `New`, `Main` | `grh-compact/lakefile.toml:1–4` |
| Lean options | `--tstack=400000`; `maxHeartbeats=4000000`; `autoImplicit=false`; `relaxedAutoImplicit=false`; `maxSynthPendingDepth=3`; `pp.unicode.fun=true` | `grh-compact/lakefile.toml:4–11`; C, not measured resource use |
| Challenge and solution | `Challenge` and `Main`; `definition_names=[]`; `enable_nanoda=true` | `grh-compact/comparator.json:1–18` |
| Permitted axioms | `propext`, `Quot.sound`, `Classical.choice` | `grh-compact/comparator.json:12–16` |
| Main source location | `grh-compact/src/Main.lean`, not project-root `Main.lean` | S |

### Five statement targets

Each name occurs in `comparator.json`, `Challenge.lean`, `src/Main.lean`, and the export lists C:9072 and C:11869.

| Theorem name | Type in `src/Main.lean` | Statement interpretation |
|---|---|---|
| `riemannHypothesis` | `RiemannHypothesis` | Mathlib's RH statement |
| `riemannZeta_eq_zero_re` | `RiemannZetaZerosOnLine` | Zeta zeros excluding negative even integers and the pole point have real part 1/2 |
| `LFunction_ne_zero_of_half_lt_re` | `DirichletLNonvanishingRightOfHalf` | Nonvanishing for real part greater than 1/2, excluding the principal-character pole |
| `LFunction_eq_zero_re` | `DirichletLZerosOnLine` | Dirichlet L-function zeros in the open critical strip have real part 1/2 |
| `LFunction_eq_zero_re_of_isPrimitive` | `PrimitiveDirichletLZerosOnLine` | The preceding strip assertion for primitive characters |

O: `src/Main.lean:4–13`, `Challenge.lean:7–20`, and `src/Statements.lean:1–16`. The Dirichlet statements quantify over nonzero natural moduli and complex-valued characters. Their scope is Dirichlet GRH, not GRH for arbitrary L-functions.

The challenge contains five intentional `sorry` placeholders. These specify goals, not solution proofs. The whitelist does not contain `sorryAx`. C:9066–9070 warns about the challenge placeholders, as expected.

The final verdict supports successful statement matching and axiom auditing **by inference**, rather than by a separate per-theorem success transcript: in Lean v4.35.0, `verifyMatch` invokes `compareAt` and `checkAxioms` before the kernels, and `compareIt` prints the final verdict afterward. This interpretation assumes the reported run used the corresponding unmodified tools and configuration. The preserved configurations and the current Lean executable hash are now reported and recorded below; a complete contemporaneous executable manifest remains unavailable. See [version-pinned Comparator implementation](https://github.com/leanprover/lean4/blob/v4.35.0/src/lake/Lake/CLI/Check.lean), functions `verifyMatch` and `compareIt`.

## 3. Source build

| Result | Value | Class and source |
|---|---|---|
| Start | `2026-11-26T22:53:09+01:00` | O, B:1 |
| End | `2026-11-26T23:41:53+01:00` | O, B:2798 |
| Elapsed interval | 2,924 s = 48 min 44 s | D, subtraction of B timestamps |
| Successful Lake job total | 9,843 | O, B:2797 |
| Exit code | 0 | O, B:2799 |
| Explicitly logged project module builds | 794: 573 `Lib`, 219 `New`, `Statements`, `Main` | D, all B progress records |
| Final project modules | `New.Main`, `Main` | O, B:2795–2796 |
| Mathlib cache used | Recovered execution account reports precompiled artifacts; B begins at job 9047 without Mathlib build records | T + I; the Dell cache log is a separate record |

The 9,843 figure is Lake's completed job total, not a count of locally compiled RH modules. All 794 compact `src/**/*.lean` module names are represented by build records. Existing dependencies are consistent with cache use, but B alone cannot distinguish downloaded cache artifacts from previously built dependencies.

The interval is whole-command wall-clock time from wrapper timestamps. The recovered command is lake build --fail-fast --no-ansi, with LEAN_NUM_THREADS=8. Its wrapper used tee and PIPESTATUS to preserve the process exit status (T).

B includes deprecation/linter warnings and informational tactic diagnostics. In particular, B:2059 and B:2703 contain an `Error in Linarith.normalizeDenominatorsLHS` message at **info** severity. These were nonfatal: the enclosing build completes and exits 0. The report must not claim that the logs contain no occurrence of the word “error.”

## 4. Successful Comparator retry

| Result | Value | Class and source |
|---|---|---|
| Recovered command | `lake comparator --paranoid` | T; stage sequence in C corroborates the mode, but the shell command is not echoed |
| Start | `2026-11-27T01:35:59+01:00` | O, C:1 |
| End | `2026-11-27T05:23:14+01:00` | O, C:11999 |
| Elapsed interval | 13,635 s = 3 h 47 min 15 s | D, subtraction of C timestamps |
| Exit code | 0 | O, C:12000 |
| Final verdict | `Your solution is okay!` | O, C:11998 |

### Notable quantitative observations

The following observations support the manuscript's **Verification at a glance** table. B and C denote the public build and Comparator logs identified above; references are one-based line numbers, unchanged by sanitization.

| Observation | Exact evidence or extraction |
|---|---|
| Five theorem targets | The five names in [comparator.json](../reproducibility/comparator.json), theorem_names; all occur in the challenge export C:9072 and solution export C:11869. These export lists additionally include axioms and primitive constants, which are not counted as target theorems. |
| 794 compact-project modules built | B's project-module build records match all 794 compact source-module names: 573 Lib, 219 New, Statements, and Main; see section 3. |
| 8,625 Mathlib build records | Count C progress records marked `Built` whose module is `Mathlib` or begins `Mathlib.`; the exact extraction rule is in the reproducibility appendix. First match: C:217, Mathlib.Tactic.Linter.DirectoryDependency. Last match: C:9062, the aggregate Mathlib module. This is a count of matching records, without deduplication. |
| 204,580 lean4lean declarations | C:11986: `checked 204580 declarations`; acceptance follows at C:11987. |
| 204,583 con-leche declarations | C:11991: `con-leche: accepted 204583 declarations (--verified)`; acceptance at C:11992. |
| 204,583 con-ron declarations | C:11994: `con-ron: accepted 204583 declarations (--verified)`; acceptance at C:11995. |
| Seven successful checker invocations | Acceptance records at C:11871,11873,11987,11989,11992,11995,11997, in the order listed below. Six distinct checker labels; nanoda appears twice. |
| Source build: 48 min 44 s; exit 0 | B:1 and B:2798 give the timestamps; B:2799 records exit 0. |
| Comparator: 3 h 47 min 15 s; exit 0 | C:1 and C:11999 give the timestamps; C:12000 records exit 0. |
| Dell reuse: 28.319 s; exit 0 | Recovered terminal evidence, recorded separately in [result.json](../dell-experiment/result.json) and [RECOVERED_EVIDENCE.md](RECOVERED_EVIDENCE.md); not a measurement from B or C. |

The five targets, 794 source modules, 8,625 compilation records, and checker declaration counts are different units. Mathlib build records show substantial dependency compilation during the paranoid workflow; they are not mathematical-declaration counts. The checker-specific totals describe the exported environments processed by the corresponding checkers. They are not counts of distinct RH theorems, do not establish uniqueness or project novelty of every declaration, and do not measure mathematical complexity.

The three-declaration difference between lean4lean and con-leche/con-ron remains unexplained. No cause or common counting convention is inferred. The Dell run uses the community repository derived from the readable edition and Lean 4.37.0-rc1; the Spark run uses the compact edition and Lean 4.35.0. Their timings illustrate verification versus cached reuse, not relative hardware performance.

### Completed stages, in observed order

| Stage | Evidence |
|---|---|
| Dependency materialization | C:3–30; includes the pinned Mathlib revision |
| Challenge build | C:31–9071; successful total 9,056 jobs |
| Challenge export | C:9072; five targets and permitted axioms listed |
| Main build | C:9073–11868; successful total 9,841 jobs |
| Main export | C:11869; same target list |
| Statement matching and axiom audit | I from final verdict, configuration, and version-pinned control flow; not separately printed |
| nanoda, first invocation | C:11870–11871: running, then accepts |
| Lean paranoid kernel | C:11872–11873: running, then accepts |
| lean4lean | C:11874–11987: running, checked 204,580 declarations (11986), accepts (11987) |
| nanoda, second invocation | C:11988–11989: running, then accepts |
| con-leche | C:11990–11992: running, accepted 204,583 declarations in `--verified` mode, accepts |
| con-ron | C:11993–11995: running, accepted 204,583 declarations in `--verified` mode, accepts |
| Lean default kernel | C:11996–11997: running, then accepts |
| Completion | C:11998–12000: positive verdict, end timestamp, exit 0 |

Seven successful checker invocations are recorded, representing six distinct labels; nanoda is repeated. Lean default and paranoid are variants of Lean's checker, and checker agreement should not be described as seven independent implementations. The reason for the three-declaration count difference between lean4lean and con-leche/con-ron was not established in this audit; retain each checker's own count.

**Dependency-build distinction:** C records 8,625 `Built Mathlib...` entries, including the aggregate `Mathlib` module, plus other dependency builds. It then builds 573 `Lib`, 219 `New`, and `Main`, with `Statements` built for the challenge and replayed in the Main build. Therefore this retry interval includes dependency compilation and cannot be presented as pure kernel-checking time or as wholly cache-satisfied dependency preparation.

No rejecting checker verdict, fatal build error, or nonzero final exit appears in C. The five challenge-placeholder warnings and two informational Linarith diagnostics (C:11076,11798) do not prevent completion. This supports successful completion with no unresolved failure indicated by the supplied log; it is not an independent re-execution.

The earlier interrupted attempt is A only: its `comparator.log` was not supplied in this environment. It is excluded from successful results. Its duration, termination cause, and partial checker results remain unknown.

## 5. Recovered environment and execution controls

| Item | Value | Evidence |
|---|---|---|
| Machine / architecture | NVIDIA DGX Spark / AArch64 | A; architecture corroborated by R |
| OS / kernel | Ubuntu 24.04.4 LTS / 6.17.0-1018-nvidia | R, post-experiment inspection |
| CPU | 20 ARM cores, including Cortex-X925 and Cortex-A725 | R |
| Unified memory | 128 GB nominal | A |
| Lean | 4.35.0; commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc` | R; version pin also O |
| Lake | `5.0.0-src+eb6cafb` | R |
| Bubblewrap | 0.9.0 | R |
| Current Lean executable SHA-256 | `72d674b469a5732f69b4d6408c215040c227cc25b4c6b7c7826c16fe19e088b3` | R; not recomputed in this audit |
| CPU affinity | Logical CPUs 0–7, both runs | T/C |
| MemoryMax | Build: 48G (48 GiB); Comparator: 72G (72 GiB) | T/C |
| MemorySwapMax | 0, both runs | T/C |
| Timeout / priority | 48 hours / nice 10, both runs | T/C |
| Build threads / flags | LEAN_NUM_THREADS=8; --fail-fast --no-ansi | T |
| Comparator context | Separate clean checkout; Bubblewrap with Ubuntu AppArmor profile; persistent tmux | T |
| Docker | No containers created for verification | A |

B:2 and C:2 identify transient systemd scopes; their resource settings are supplied by the recovered execution record. The current software and preserved-source observations identify the post-experiment environment. They do not establish a complete contemporaneous executable identity.

This is one successful source build and one successful Comparator run, not a controlled hardware benchmark. Configured memory ceilings are not measured peaks; peak memory and individual checker wall times were not recorded.

## 6. Dell cache preparation and theorem reuse

The recovered evidence identifies K as the Dell cache-preparation log. K:8 names Mathlib `31ce06eaadf4` and Tau Ceti `2a9233e5be32675476ae438bef6f6dd4ba93eb64`. K:12 records cache key `7b5bb9923366cc51160dfb6e46d23932e782fea4` and 802 modules; K:13 reports 802 mapped and none missing; K:14 reports unpacking with 24 workers. K:15 announces the no-build check (O). This is the community-cache workflow, not the compact Spark Mathlib cache.

The separate recovered contemporaneous terminal excerpt records `CACHE EXIT CODE: 0` (T). That evidence supplies the successful cache-workflow exit; the line is absent from K and has not been inserted into either log copy.

The recovered Dell inspection reports repository commit `7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc` and `leanprover/lean4:v4.37.0-rc1` (R); the pinned public toolchain agrees (P). The preserved demonstration hash is `75e1ad40c7c725503ae2318d8c56a8419a7d2826feb5295136c8a0ef574fe06b` (R). The newly supplied source, transcribed with its comments into [RH_Dell_Demo.lean](../dell-experiment/RH_Dell_Demo.lean), reproduces that hash exactly (O).

The terminal account specifies Dell Latitude 7390 2-in-1, x86-64, approximately 14 GiB usable RAM; command `time timeout 15m lake env lean RH_Dell_Demo.lean`; 28.319 s; exit 0; and this query output (T):

```text
riemannHypothesis : RiemannHypothesis
LFunction_eq_zero_re : DirichletLZerosOnLine
```

The full terminal capture was not supplied, but the excerpts, source identity, and cache-log provenance are now available. The elapsed figure covers the Lean invocation, not cache acquisition. The small theorem RH_on_my_Dell refers to an imported constant: this demonstrates reuse without fresh verification of the complete imported proof.

## 7. Source sizes and prior work

The original formalization comprised approximately 17 million source lines. The [community statement](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) gives that scale; [Sutherland’s updated original-proof report](https://math.mit.edu/~drew/grh/) reports 17,374,215 physical lines, including blank lines (P). No original-source recount was performed here.

The inspected root README attributes the shorter editions to Luke Sernau's collaboration with Anthropic colleagues and Claude, following Levent Alpöge's work with Claude (S:`README.md:9–16`). It reports approximately 300,000 lines of code for the readable edition and 76,000 for the compact edition. Local counts under each edition's `src/`, including comments, are:

| Edition | Lean files | Physical lines, including blank lines | Nonblank lines, including comments |
|---|---:|---:|---:|
| Readable | 803 | 477,124 | 432,527 |
| Compact | 794 | 112,827 | 95,030 |

These are D from `Path.rglob("*.lean")` and Python `splitlines()`; blank means `not line.strip()`. They do not recalculate code-only line counts.

External primary references were accessed on 2026-11-27:

- [Andrew Sutherland, original-proof verification](https://math.mit.edu/~drew/grh/): page updated 2026-11-27 17:27 UTC; original Lean/Mathlib v4.33.1 experiment and subsequent checker runs.
- [Andrew Sutherland, shorter-proof verification](https://math.mit.edu/~drew/shortgrh/): page updated 2026-11-27 17:27 UTC; identifies source `72fead10`, Lean v4.35.0 and Mathlib `56a00585`, and prior successful paranoid checks of both editions. These are published results, not local measurements.
- The [compact remote timeline](https://math.mit.edu/~drew/shortgrh/compact-lake-comparator-paranoid-remote-timeline.txt) independently records exit 0 at `2026-11-26T00:49:14Z`, preceding the author's run.
- The [community README at the Dell revision](https://github.com/leanprover-community/riemann-hypothesis/blob/7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc/README.md) identifies the readable edition at `72fead102f663d5c7a407964a13dc0cf9d977207` as its basis.

The manuscript summarizes checker outcomes from Sutherland's reports; this audit does not reproduce all of his checks. No priority claim or identity claim for complete formal environments is supported.


## 8. Publication status

The revised [manuscript](../paper/REPORT.md), [reproducibility appendix](../reproducibility/REPRODUCIBILITY.md), and [review questions](../OPEN_QUESTIONS.md) incorporate the recovered evidence. Earlier public versions and all original records are preserved privately. The scientific manuscript and revised five-page [AMS PDF](../paper/REPORT.pdf) are approved; the PDF is included in GitHub and inspected against the current source, and [license scopes](../LICENSE-NOTES.md) are documented. [BUILD.md](../BUILD.md) records the author-supplied Overleaf provenance and absence of a compilation log. The PDF was deposited separately from the reproducibility ZIP in the [published Zenodo record](https://zenodo.org/records/24615971) on 28 November 2026, DOI `10.5281/zenodo.24615971`. The published archive predates this GitHub-only DOI metadata update and remains unchanged.
