# Independent Reproduction of the Riemann Hypothesis Lean Verification on NVIDIA DGX Spark (ARM64)

**Verification note — AMS source awaiting the final Overleaf-generated PDF; revised 28 November 2026**

Author: **Zoltán Gábor Molnár**  
Department of Algebra and Geometry, Institute of Mathematics, Faculty of Natural Sciences, Budapest University of Technology and Economics, Budapest, Hungary.

Corresponding author: molnar.zoltan.gabor@ttk.bme.hu.

Mathematics Subject Classification (2020): Primary 68V20; Secondary 68V15.

Keywords: Riemann Hypothesis; generalized Riemann hypothesis; Lean 4; formal verification; proof assistants; independent verification; reproducibility.

## Abstract

Five formal targets expressing the Riemann Hypothesis (RH) and GRH for Dirichlet $L$-functions were checked within an exported environment for which different proof checkers reported processing more than 204,000 declarations: lean4lean checked 204,580, while con-leche and con-ron each accepted 204,583. All seven recorded checker invocations accepted the solution. This note documents successful reproduction of the complete paranoid Comparator workflow for the compact Lean formalization on an NVIDIA DGX Spark (ARM64). The counts make visible the formal infrastructure behind the concise target statements. A complementary experiment reused a cached RH theorem on a conventional Dell laptop. The contribution is an independently inspectable verification record, not a new proof or a claim of first verification.

## 1. Introduction

The formal verification of a mathematical proof is fundamentally different from its traditional examination: rather than assessing the argument through mathematical reading, a proof assistant checks that explicitly constructed proof terms establish precisely specified propositions. The recent Lean formalization of the Riemann Hypothesis and its generalization to Dirichlet $L$-functions provides a particularly striking instance of this approach [1, 3, 7]. Following the original formalization and its subsequent shorter versions, the verification procedures have already been successfully executed by other researchers [9, 10]. The purpose of the present note is more modest: to document an independent reproduction of the compact version's verification on an ARM64 computer, to examine what the recorded checks establish, and to illustrate how the resulting formalized theorem can be used on an ordinary laptop. The following summary gives the principal quantitative observations from these computations.

## Verification at a glance

| Observation | Result |
|---|---|
| Formal theorem targets | 5 |
| Compact-project Lean modules built | 794 |
| Mathlib build records in Comparator | 8,625 |
| lean4lean declarations checked | 204,580 |
| con-leche / con-ron declarations accepted | 204,583 each, verified mode |
| Successful checker invocations | 7, with 6 distinct labels |
| Source-build duration | 48 min 44 s; exit 0 |
| Paranoid Comparator duration | 3 h 47 min 15 s; exit 0 |
| Cached RH theorem reuse on Dell | 28.319 s; exit 0 |

Targets, source modules, build-log records, and checker-reported declarations are different counting units. The declaration totals are not counts of distinct RH theorems or of declarations all newly created by this project; uniqueness is not asserted. They do not measure mathematical complexity. The Dell observation concerns a different source edition, toolchain, and workload. Every entry is traced in the [quantitative evidence summary](../evidence/EVIDENCE.md#notable-quantitative-observations).

## 2. What mathematical statements were checked?

The compact project's interface specifies five targets:

| Target | Mathematical content |
|---|---|
| `riemannHypothesis` | Mathlib's `RiemannHypothesis` |
| `riemannZeta_eq_zero_re` | Zeta zeros other than negative even integers, with the pole point excluded, satisfy $\operatorname{Re}(s)=\tfrac{1}{2}$ |
| `LFunction_ne_zero_of_half_lt_re` | Dirichlet $L$-functions are nonzero for $\operatorname{Re}(s)>\tfrac{1}{2}$, except for the principal-character pole |
| `LFunction_eq_zero_re` | Dirichlet $L$-function zeros in $0<\operatorname{Re}(s)<1$ satisfy $\operatorname{Re}(s)=\tfrac{1}{2}$ |
| `LFunction_eq_zero_re_of_isPrimitive` | The preceding assertion for primitive characters |

The Dirichlet statements quantify over nonzero natural moduli and $\mathbb{C}$-valued characters. “GRH” here therefore means Dirichlet GRH. The zeta formulation explicitly excludes $s=1$, distinguishing the analytic pole from the total function used in Lean. The precise declarations are given by the pinned project interface and Mathlib definition [5, 7].

The source descends from Levent Alpöge's approximately 17-million-line formalization, released on 20 November 2026 [1, 3, 9]. Sernau and Anthropic collaborators produced readable and compact editions of approximately 300,000 and 76,000 code lines respectively [7, 10]. Andrew Sutherland had already verified the original and both shorter editions, including paranoid Comparator acceptance of the compact edition on two machines [9, 10]. Michael Rubinstein also reported a successful `lake comparator --paranoid` check of the compact edition; the Waterloo cluster disallowed Comparator's sandbox, so his run disabled it [6]. Sho Sonoda reported a successful compact-edition build and standard Comparator run on AArch64 at RIKEN R-CCS, with nanoda and the Lean default kernel accepting the solution [8]. These prior results are acknowledged without asserting identity of the editions' complete formal environments.

The Spark experiment used the compact project [7] at `72fead102f663d5c7a407964a13dc0cf9d977207`, Lean 4.35.0, and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` [5]. The source pins were inspected locally and corroborated by recovered post-execution checks of the preserved Spark directories.

## 3. What did the Comparator actually do?

Lean represents a proposition as a type and a proof as a term. Its kernel checks the term against that type under the rules of dependent type theory and the declarations it uses. The relevant object is thus more than a displayed theorem statement: checking its proof also requires its formal dependencies.

Comparator builds and exports a challenge and a solution. In Lean 4.35.0, it compares target declarations' names, universe parameters, and types, then traverses relevant dependencies to compare their declarations. Agreement of theorem names alone is insufficient. A separate audit follows solution-target dependencies and rejects axioms outside the whitelist. See [2], `Compare.lean` and `Axioms.lean`.

The permitted axioms are `propext`, `Quot.sound`, and `Classical.choice`: propositional extensionality, quotient soundness, and classical choice. They are standard foundational assumptions, not additional hypotheses about RH. The challenge's placeholder proofs do not permit `sorryAx` in the solution.

Statement matching and axiom auditing precede the kernel stages in the version-pinned implementation [2], `Check.lean`. The final positive verdict therefore supports their success under that implementation and configuration. The log does not print separate matching verdicts or per-target axiom lists.

The source build imported precompiled Mathlib artifacts while freshly compiling the compact project's 794 modules. Comparator ran in a separate clean checkout with Bubblewrap and additionally compiled dependencies before exporting and checking the solution. Cached import and independent checking of exported proofs are distinct operations.

## 4. Results and the scale of the dependency environment

The five target declarations are concise, but they sit within a substantial formal dependency environment. The log reports `checked 204580 declarations` for lean4lean and `accepted 204583 declarations (--verified)` for each of con-leche and con-ron. These are checker-specific reports about the exported environments they processed. The three-declaration difference remains unexplained; no common counting convention is imposed.

The same log contains 8,625 `Built Mathlib...` records, including the aggregate Mathlib module. This counts compilation messages, not declarations, and shows that the paranoid workflow involved substantial dependency compilation as well as proof export and checking. Neither the compilation-record total nor the declaration counts determine proof-object size or computational complexity.

The recorded acceptance order is nanoda, Lean paranoid, lean4lean, nanoda again, con-leche in verified mode, con-ron in verified mode, and Lean default. The terminal verdict is `Your solution is okay!`. These are seven successful invocations with six labels, not seven independent implementations: nanoda occurs twice, and Lean's default and paranoid kernels are related variants. Agreement across implementations strengthens confidence against an error confined to one checker while retaining shared assumptions about the exported input and logic.

The source build completed 9,843 Lake jobs on 26 November 2026 in 48 min 44 s; Comparator completed on 27 November in 3 h 47 min 15 s. Both exited 0. These are whole-workflow intervals derived from log timestamps; Comparator's interval includes dependency preparation, compilation, export, matching, auditing, and checking.

Recovered execution settings specify CPUs 0–7 and memory ceilings of 48 GiB for the build and 72 GiB for Comparator. The [appendix](../reproducibility/REPRODUCIBILITY.md) records the complete recovered settings. Matching SHA-256 values reported from Spark and Dell agree with the inspected original logs. Public logs preserve the results with only transient identifiers redacted. Post-execution source, configuration, and software observations strengthen provenance without attesting every historical executable. The [evidence inventory](../evidence/EVIDENCE.md) records these distinctions and precise line references.

## 5. Reuse of the RH theorem on a laptop

The complementary experiment used a Dell Latitude 7390 2-in-1, x86-64, with approximately 14 GiB usable RAM. Its community repository revision [4], `7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc`, derives from the readable edition and uses Lean 4.37.0-rc1. It is not the compact Spark source edition or toolchain.

The inspected cache log records 802 mapped RH modules and reaches the no-build check; a separate recovered terminal excerpt records `CACHE EXIT CODE: 0`. After importing `Main`, the demonstration queries the RH and Dirichlet-GRH declarations and proves:

```lean
theorem RH_on_my_Dell : RiemannHypothesis := by
  exact riemannHypothesis
```

The preserved source's checksum matches the packaged demonstration. The recovered command `time timeout 15m lake env lean RH_Dell_Demo.lean` completed in 28.319 s with exit code 0. This is the time for import and reuse, excluding cache preparation.

The contrast is between checking a proof environment and using an available theorem in subsequent formal work. Importing cached declarations does not independently replay their complete proofs; the short new proof refers to the imported RH constant. The two machines' timings are not a performance comparison.

## 6. Scope and conclusion

This is one successful reproduction of a formal verification workflow, not a controlled hardware benchmark. Configured limits are reported; peak resource consumption was not measured.

The mathematical interpretation of the formal statements, foundational logic, export handling, statement matching, axiom audit, and kernel implementations remain part of the trust account. Machine acceptance does not provide human understanding of the mathematical argument. Within this scope, the inspectable record connects five target statements to the large dependency environment checked on ARM64, and distinguishes that verification from subsequent theorem reuse.

**AI disclosure.** The creators document AI assistance in the original formalization and shorter editions. AI also assisted workflow planning, output interpretation, evidence organization, and drafting here. Executed Lean/Comparator programs and their checkers produced the verdicts. The human author remains responsible for the scientific claims; no AI system is a coauthor. This revision involved no new proof-checking run.

## References

Online sources accessed 27–28 November 2026; repository links retain the cited revisions.

[1] Levent Alpöge, *[Announcement of the Riemann Hypothesis formalization]*, untitled online note, November 2026, [alpo.ge/remark.pdf](https://alpo.ge/remark.pdf).

[2] Lean FRO, *Lean 4: Comparator*, source code, version 4.35.0, 2026, [github.com/leanprover/lean4](https://github.com/leanprover/lean4/tree/v4.35.0); cited files: [Compare.lean](https://github.com/leanprover/lean4/blob/v4.35.0/src/lake/Lake/Check/Compare.lean), [Axioms.lean](https://github.com/leanprover/lean4/blob/v4.35.0/src/lake/Lake/Check/Axioms.lean), and [Check.lean](https://github.com/leanprover/lean4/blob/v4.35.0/src/lake/Lake/CLI/Check.lean).

[3] Lean FRO and Mathlib Initiative, *Lean verification of the Riemann Hypothesis*, Lean community blog, 21 November 2026, [leanprover-community.github.io/blog/posts/riemann-hypothesis/](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/).

[4] Lean prover community, *Riemann Hypothesis*, source code, revision `7c4ccbd6`, 2026, [github.com/leanprover-community/riemann-hypothesis](https://github.com/leanprover-community/riemann-hypothesis/blob/7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc/README.md).

[5] Mathlib community, *The Lean mathematical library*, source code, revision `56a00585`, 2026, [github.com/leanprover-community/mathlib4](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679); cited file: [RiemannZeta.lean](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/NumberTheory/LSeries/RiemannZeta.lean).

[6] Michael Rubinstein, *An independent check of the short Lean proof of RH and GRH*, online verification report, updated 26 November 2026, [mrubinst.github.io/grh-lean-compact-check/](https://mrubinst.github.io/grh-lean-compact-check/).

[7] Luke Sernau and collaborators, *GRH for Dirichlet $L$-functions, in Lean 4*, source code, revision `72fead10`, 25 November 2026, [github.com/lsernau/grh-lean](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207); cited file: [Statements.lean](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Statements.lean).

[8] Sho Sonoda, *Shorter proof: the repository lsernau/grh-lean*, in *Independent build report on Alpöge's Lean formal proof of the Riemann Hypothesis*, 26 November 2026, [shosonoda.github.io/lean-rh-alpoge/grh.html](https://shosonoda.github.io/lean-rh-alpoge/grh.html).

[9] Andrew Sutherland, *Verification files for the Lean proof of the Riemann Hypothesis*, Massachusetts Institute of Technology, 2026 (updated 27 November), [math.mit.edu/~drew/grh/](https://math.mit.edu/~drew/grh/).

[10] ———, *Verification files for the shorter Lean proof of RH and of GRH for Dirichlet $L$-functions*, Massachusetts Institute of Technology, 2026 (updated 27 November), [math.mit.edu/~drew/shortgrh/](https://math.mit.edu/~drew/shortgrh/).
