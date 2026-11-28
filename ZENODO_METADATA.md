# Zenodo metadata draft

| Field | Prepared value / required action |
|---|---|
| Title | Independent Reproduction of the Riemann Hypothesis Lean Verification on NVIDIA DGX Spark (ARM64) |
| Manuscript title | Independent Reproduction of the Riemann Hypothesis Lean Verification on NVIDIA DGX Spark (ARM64) |
| Resource | Technical report with supporting reproducibility materials; select the applicable publication/report type when creating the record |
| Creator | Zoltán Gábor Molnár |
| Affiliation | Department of Algebra and Geometry, Institute of Mathematics, Faculty of Natural Sciences, Budapest University of Technology and Economics, Budapest, Hungary |
| Corresponding author email | molnar.zoltan.gabor@ttk.bme.hu (intended public academic contact) |
| Build status | Revised five-page AMS PDF included and inspected; final author confirmation of this exact export remains; see BUILD.md |
| MSC 2020 | Primary 68V20; Secondary 68V15 |
| ORCID | Not supplied; omit unless provided |
| Publication date | Not assigned; enter the actual release date |
| DOI | Not assigned or reserved; use only a DOI issued by Zenodo |
| License | Manuscript: CC BY 4.0. Original reproduction scripts: Apache-2.0. The archive has additional retained licenses and generated-record exceptions; see LICENSE-NOTES.md |
| Language | English |
| Keywords | Riemann Hypothesis; generalized Riemann hypothesis; Lean 4; formal verification; proof assistants; independent verification; reproducibility |
| Experiment dates | Spark source build: 26 November 2026; successful Comparator retry: 27 November 2026 |
| Version | To be assigned by the author for the deposit |
| Related works | Pinned source repositories and prior verification reports cited in the manuscript; these are not repositories owned by this study |

## Description

This technical report documents reproduction of verification of an existing compact Lean formalization of the Riemann Hypothesis and GRH for Dirichlet L-functions. Supplied logs establish successful compilation of 794 compact-project modules within a 9,843-job Lake build graph in 48 min 44 s, and successful completion of the paranoid Comparator workflow in 3 h 47 min 15 s, both with exit code 0. Seven checker invocations accepted the exported solution. The runs used an NVIDIA DGX Spark ARM64 system with CPUs 0–7 and configured memory ceilings. Recovered original-log comparisons, preserved-source/configuration checks, and post-experiment software identification strengthen the evidence record.

A separate Dell Latitude experiment documented by recovered terminal evidence demonstrates theorem reuse from precompiled artifacts in 28.319 s. It does not independently recheck the complete imported proof. The package contains the manuscript, sanitized logs, provenance inventory, source/dependency pins, and reconstructed reproduction procedures. It claims neither a new mathematical proof nor first verification.

The records distinguish inspected evidence, derived elapsed intervals, author-supplied terminal evidence, post-experiment inspections, resource limits, and published prior work. The work is a verification record, not a controlled hardware benchmark; configured memory limits are not measured peaks. AI assistance was used in workflow planning, interpretation, evidence organization, and drafting; executed proof-checking programs produced the recorded verdicts. The human author is responsible for final scientific claims.

## Manual deposit files and license description

After final author review and selection of a fixed release version, upload the manuscript PDF and a ZIP of the approved public reproducibility package. Create the ZIP only after that review, include all license texts and upstream notices, and record a SHA-256 checksum for the exact archive bytes. No archive is created by this cleanup. Do not enable GitHub–Zenodo automatic archiving.

Use **Creative Commons Attribution 4.0 International (CC BY 4.0)** as the manuscript's primary license. Add this scope statement to the deposit description:

> The original manuscript and explanatory documentation are licensed under CC BY 4.0. The two original reproduction scripts are separately licensed under Apache 2.0. Third-party configuration and excerpts retain their upstream licenses and attribution. The preserved Dell Lean demonstration retains its existing GPLv3 treatment. Generated logs and factual records have separately documented provenance and rights; no blanket copyright grant over third-party tool output is asserted. See LICENSE-NOTES.md in the accompanying archive for the complete file scopes and preserved earlier GPL grants.

A primary manuscript license does not make every archive member CC BY 4.0. No DOI, release, upload, or automatic archiving has been created by this cleanup.
