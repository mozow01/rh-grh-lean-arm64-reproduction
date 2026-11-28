# License and attribution notes

Copyright 2026 Zoltán Gábor Molnár, for his original contributions to this repository.
Academic contact: [molnar.zoltan.gabor@ttk.bme.hu](mailto:molnar.zoltan.gabor@ttk.bme.hu).

This repository has mixed licensing. The root [LICENSE](LICENSE) applies only to the author's original manuscript and explanatory documentation. It does not override file-specific licenses, upstream rights, or the exceptions below. Grants extend only to rights the author holds; no ownership of Lean, Mathlib, Comparator, or upstream RH source code is claimed. The manuscript, documentation, and reconstructed scripts were prepared for this study with AI assistance.

## File scope

| Files or material | License and provenance |
|---|---|
| `paper/REPORT.md`, `paper/REPORT.tex`, `paper/REPORT.pdf` | Original manuscript: **CC BY 4.0**. Quoted code and tool output retain their source rights. |
| Original prose in root `*.md`, `paper/BUILD.md`, `evidence/*.md`, `reproducibility/*.md`, and `dell-experiment/README.md`; original descriptive text in `CITATION.cff` | **CC BY 4.0**, excluding attributed upstream excerpts and reproduced output. |
| `reproducibility/scripts/reproduce-arm64.sh`, `reproducibility/scripts/reproduce-dell.sh` | **Apache-2.0**, under [LICENSE-APACHE-2.0](LICENSE-APACHE-2.0). Reconstructed procedures written for this repository, not the historical wrappers. Inspection found no copied implementation or incompatible third-party notice. Invoked or downloaded tools retain their own licenses. |
| `reproducibility/comparator.json`; the Comparator JSON and Lake configuration excerpts in `reproducibility/REPRODUCIBILITY.md` | Upstream **Apache-2.0**, with the retained license and notice below; not relicensed as original documentation. |
| `dell-experiment/RH_Dell_Demo.lean` and its reproduced code excerpts | Preserved recovered experiment source, outside the two-script Apache grant. Its existing **GPLv3** treatment is retained under [LICENSE-GPL-3.0](LICENSE-GPL-3.0); no separate Apache grant is established here. Imported upstream declarations remain subject to their own rights. |
| `evidence/*.log`, `dell-experiment/theorem-output.txt`, and reproduced terminal/tool-output excerpts | Generated records: see the separate rights explanation below; no blanket CC BY or Apache grant is asserted. |
| `dell-experiment/result.json`, `reproducibility/dependency-pins.json`, and checksum manifests | Factual measurements, provenance, dependency identifiers, and hashes. No exclusive ownership of these facts is claimed; embedded third-party output retains its source rights. |
| License texts and `reproducibility/third-party/*` | Retained legal texts and upstream attribution, under their own terms; outside the original-documentation grant. |

## Upstream attribution

The copied configuration and Lake excerpt come from [lsernau/grh-lean at `72fead102f663d5c7a407964a13dc0cf9d977207`](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207), in `grh-compact`. Its [license](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/LICENSE) is retained verbatim as [Apache-2.0.txt](reproducibility/third-party/Apache-2.0.txt); its compact-edition notice is retained verbatim as [GRH-NOTICE.txt](reproducibility/third-party/GRH-NOTICE.txt), including **Copyright 2026 Anthropic, PBC** and the attribution to Levent Alpöge. References to `LICENSE`, `README.md`, and `ATTRIBUTION.md` inside that notice refer to the upstream project, not the root CC BY license here. The notice describes upstream components, not a claim that all are bundled here.

[Lean](https://github.com/leanprover/lean4/blob/v4.35.0/LICENSE), [Mathlib](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/LICENSE), Comparator, other checkers, and upstream RH projects retain their original licenses. Full source trees, proof exports, and compiled caches are not bundled. No license for Alpöge's original publication is inferred from the shorter rewriting's license, and no endorsement is implied.

## Generated logs and factual records

The Spark build and Comparator logs and the Dell cache log are supplied experimental records. Their origins and the two existing identifier redactions are documented in [EVIDENCE.md](evidence/EVIDENCE.md), [RECOVERED_EVIDENCE.md](evidence/RECOVERED_EVIDENCE.md), and [SANITIZATION.md](evidence/SANITIZATION.md). Dell query output and timings come from recovered terminal excerpts described in [dell-experiment/README.md](dell-experiment/README.md).

Measurements, timestamps, exit codes, counts, and hashes are factual records; they are distinct from potentially copyrightable diagnostics, source/tactic excerpts, theorem statements, or other tool output. Running a tool or collecting its output does not establish exclusive copyright ownership of that output. Any applicable third-party rights and attribution requirements remain with the source material. These records are preserved without a new blanket license; this documentation grants no third-party rights. Any earlier valid grants remain effective under their terms. Reuse of protectable excerpts requires the applicable upstream permission or a relevant legal exception. The author's separate explanatory prose is CC BY 4.0.

## Earlier GPL grants and published Zenodo deposit

The previous root GPLv3 text is preserved byte for byte in [LICENSE-GPL-3.0](LICENSE-GPL-3.0). Earlier valid GPL grants are not revoked, and published history is not rewritten. The CC BY and Apache grants above are additional permissions for the identified original works; they do not relicense third-party material. The recovered Dell source remains an explicit exception to the new two-script Apache grant.

For the [published manual Zenodo deposit](https://zenodo.org/records/24615971), the manuscript's primary license is **Creative Commons Attribution 4.0 International (CC BY 4.0)**. The accompanying reproduction scripts are separately **Apache-2.0**. The reproducibility archive includes these notes, all license texts, and upstream notices; the Dell-source and generated-record exceptions are described here. Do not label the entire archive as uniformly CC BY or Apache. `CITATION.cff` assigns CC BY only to its preferred manuscript citation and leaves the mixed repository without a blanket license field.

The complete license texts were obtained from the official [CC BY 4.0 plain text](https://creativecommons.org/licenses/by/4.0/legalcode.txt) and [Apache 2.0 plain text](https://www.apache.org/licenses/LICENSE-2.0.txt). Attribution for the original manuscript and documentation should identify Zoltán Gábor Molnár, retain the license reference, and identify modifications as required by CC BY 4.0.
