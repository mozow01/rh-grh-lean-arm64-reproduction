# License and attribution notes

The author's existing GitHub checkout contains the GNU General Public License, version 3, in [LICENSE](LICENSE). That file is preserved byte for byte. This preparation makes no new license selection or change to that file. The author should confirm the intended scope for the manuscript, experiment records, demonstration, and newly prepared scripts before deposit; the citation metadata therefore still omits a license field.

## Material included

| Material | Provenance and treatment |
|---|---|
| Manuscript, evidence descriptions, metadata, and reconstructed scripts | Prepared for this study with AI assistance; scientific content approved, licensing decision pending |
| Main experiment logs | Supplied experimental records, sanitized only as documented; contain tool diagnostics and small source/tactic excerpts |
| Dell demonstration, output, and result record | Recovered source transcribed with original comments and verified against the supplied preserved-source hash; outputs and timing from recovered terminal excerpts |
| `reproducibility/comparator.json` | Unmodified copy of the compact project's configuration at commit `72fead102f663d5c7a407964a13dc0cf9d977207` |
| Lake configuration excerpt in the appendix | Selected unmodified lines from that revision's `grh-compact/lakefile.toml`; omissions are identified |
| Dependency pins | Factual inventory derived from the pinned manifest; full upstream source trees are not redistributed |
| `reproducibility/third-party/Apache-2.0.txt` and `GRH-NOTICE.txt` | Retained upstream license and notice, accompanying the copied configuration and excerpt |

The [pinned Sernau repository license](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/LICENSE) is Apache-2.0. Its compact-edition notice credits **Copyright 2026 Anthropic, PBC**. Retaining that existing license and notice does not license the author's separate work or imply endorsement. The notice describes the upstream project; it is not a claim that every upstream component is included here.

Lean and Mathlib have their own [Lean license](https://github.com/leanprover/lean4/blob/v4.35.0/LICENSE) and [Mathlib license](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/LICENSE). Other checkers and dependencies retain their respective upstream conditions. They are referenced, not bundled. No license determination for Alpöge's original publication is inferred from the shorter rewriting's license.

## Decisions for the author

Confirm how the existing repository GPLv3 license text is intended to apply to the paper and explanatory text, experimental records, newly prepared scripts, and demonstration. If distinct licenses are chosen, state their file scopes explicitly and preserve upstream attribution. A documentation/data license and a separate software license are possible; no additional choice has been applied during this preparation.

Before deposit, confirm that the selected treatment covers the tool-output excerpts in the logs and that the small copied configuration and excerpts retain appropriate attribution. Add the approved license files and update citation and Zenodo metadata consistently. No permission to redistribute the complete proof, Mathlib tree, or compiled caches is assumed; none is included.
