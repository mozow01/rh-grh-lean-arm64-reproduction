# Published Zenodo metadata

[Published record](https://zenodo.org/records/24615971), 28 November 2026.

| Field | Publication metadata and repository context |
|---|---|
| Title | Independent Reproduction of the Riemann Hypothesis Lean Verification on NVIDIA DGX Spark (ARM64) |
| Manuscript title | Independent Reproduction of the Riemann Hypothesis Lean Verification on NVIDIA DGX Spark (ARM64) |
| Resource | Report with supporting reproducibility materials |
| Creator | Zoltán Gábor Molnár |
| Affiliation | Department of Algebra and Geometry, Institute of Mathematics, Faculty of Natural Sciences, Budapest University of Technology and Economics, Budapest, Hungary |
| Corresponding author email | molnar.zoltan.gabor@ttk.bme.hu (intended public academic contact) |
| Build status | Author-approved five-page AMS PDF included and inspected; see BUILD.md |
| MSC 2020 | Primary 68V20; Secondary 68V15 |
| ORCID | [0000-0001-7870-0179](https://orcid.org/0000-0001-7870-0179), listed on the published record |
| Publication date | 28 November 2026 (`2026-11-28`) |
| DOI | [10.5281/zenodo.24615971](https://doi.org/10.5281/zenodo.24615971) |
| License | Manuscript: CC BY 4.0. Original reproduction scripts: Apache-2.0. The archive has additional retained licenses and generated-record exceptions; see LICENSE-NOTES.md |
| Language | English |
| Keywords | Riemann Hypothesis; generalized Riemann hypothesis; Lean 4; formal verification; proof assistants; independent verification; reproducibility |
| Experiment dates | Spark source build: 26 November 2026; successful Comparator retry: 27 November 2026 |
| Version | No version value is specified in the published record; the ZIP filename includes `v1.0.0` |
| Related works | Pinned source repositories and prior verification reports cited in the manuscript; these are not repositories owned by this study |

## Description

This technical report documents reproduction of verification of an existing compact Lean formalization of the Riemann Hypothesis and GRH for Dirichlet L-functions. Supplied logs establish successful compilation of 794 compact-project modules within a 9,843-job Lake build graph in 48 min 44 s, and successful completion of the paranoid Comparator workflow in 3 h 47 min 15 s, both with exit code 0. Seven checker invocations accepted the exported solution. The runs used an NVIDIA DGX Spark ARM64 system with CPUs 0–7 and configured memory ceilings. Recovered original-log comparisons, preserved-source/configuration checks, and post-experiment software identification strengthen the evidence record.

A separate Dell Latitude experiment documented by recovered terminal evidence demonstrates theorem reuse from precompiled artifacts in 28.319 s. It does not independently recheck the complete imported proof. The two-file deposit contains the manuscript PDF separately and a reproducibility ZIP with manuscript sources, sanitized logs, provenance inventory, source/dependency pins, and reconstructed reproduction procedures. It claims neither a new mathematical proof nor first verification.

The records distinguish inspected evidence, derived elapsed intervals, author-supplied terminal evidence, post-experiment inspections, resource limits, and published prior work. The work is a verification record, not a controlled hardware benchmark; configured memory limits are not measured peaks. AI assistance was used in workflow planning, interpretation, evidence organization, and drafting; executed proof-checking programs produced the recorded verdicts. The human author is responsible for final scientific claims.

## Manual deposit files and license description

The published record contains `RH_GRH_Verification_Note.pdf` and `RH_GRH_Reproducibility_v1.0.0.zip`. GitHub retains `paper/REPORT.pdf`, while the ZIP excludes that duplicate PDF. The ZIP contains the public manuscript sources, evidence, reproducibility files, metadata, licensing information, and Dell demonstration. Its archive-specific root `SHA256SUMS` covers the archived inventory without `paper/REPORT.pdf`; the GitHub root manifest continues to cover the PDF. The published archive is fixed at an earlier Git commit and does not contain this subsequent DOI metadata update. Keep GitHub–Zenodo automatic archiving disabled.

The manuscript's primary license is **Creative Commons Attribution 4.0 International (CC BY 4.0)**. The mixed-license scope is:

> The original manuscript and explanatory documentation are licensed under CC BY 4.0. The two original reproduction scripts are separately licensed under Apache 2.0. Third-party configuration and excerpts retain their upstream licenses and attribution. The preserved Dell Lean demonstration retains its existing GPLv3 treatment. Generated logs and factual records have separately documented provenance and rights; no blanket copyright grant over third-party tool output is asserted. See LICENSE-NOTES.md in the accompanying archive for the complete file scopes and preserved earlier GPL grants.

A primary manuscript license does not make every archive member CC BY 4.0. This GitHub metadata update does not create a new DOI or change the published deposit.
