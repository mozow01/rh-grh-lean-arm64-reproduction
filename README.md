# Independent RH/GRH Lean Verification on NVIDIA DGX Spark (ARM64)

**Published verification note:** [Zenodo record](https://zenodo.org/records/24615971) · DOI: [https://doi.org/10.5281/zenodo.24615971](https://doi.org/10.5281/zenodo.24615971) · Publication date: 28 November 2026.

**Read the manuscript:** [five-page AMS PDF](paper/REPORT.pdf), [Markdown](paper/REPORT.md), and [`amsart` source](paper/REPORT.tex). PDF validation and build provenance are recorded in [BUILD.md](BUILD.md).

Author: **Zoltán Gábor Molnár**.

This repository documents an independent reproduction of an existing Lean verification of the Riemann Hypothesis and Dirichlet generalized Riemann hypothesis. The experiment ran on an NVIDIA DGX Spark (AArch64) using the compact Sernau/Anthropic edition of [lsernau/grh-lean](https://github.com/lsernau/grh-lean) at commit `72fead102f663d5c7a407964a13dc0cf9d977207`. It presents no new proof.

The complete paranoid Comparator workflow finished successfully. Its log records seven accepting checker invocations under six distinct checker labels. The relevant checkers reported more than 204,000 declarations in the exported formal environment; these are dependency-environment counts, not additional RH theorems. A separate Dell laptop experiment imported a cached RH theorem and checked a short reuse example. Its 28.319-second result measures import and theorem reuse, not fresh verification of the complete proof.

The [evidence inventory](evidence/EVIDENCE.md) links to the sanitized build and Comparator logs and explains their provenance. The [reproducibility appendix](reproducibility/REPRODUCIBILITY.md) records exact source and dependency pins, configuration, and reconstructed procedures; its scripts were not used in the original experiments. The [Dell record](dell-experiment/README.md) gives the community-source revision and recovered terminal evidence. Earlier independent checks by Andrew Sutherland, Michael Rubinstein, and Sho Sonoda are cited in the manuscript's bibliography.

For compilation instructions and PDF validation, see [BUILD.md](BUILD.md). Citation and licensing information is in [CITATION.cff](CITATION.cff) and [LICENSE-NOTES.md](LICENSE-NOTES.md).

## License

The original manuscript and explanatory documentation use **CC BY 4.0**; the author's two original reproduction scripts use **Apache 2.0**. Third-party materials retain their original licenses. [LICENSE-NOTES.md](LICENSE-NOTES.md) details file scopes, the retained GPLv3 Dell demonstration, and the separate provenance and rights considerations for generated logs.
