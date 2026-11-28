# Final author review and remaining scope

## Evidence now reconciled

The recovered record establishes the original Spark logs' agreement with the inspected copies through matching SHA-256 values. It confirms the source revision and Comparator-configuration equality in the preserved Spark directories after execution, supplies the post-experiment software identities and Lean executable hash, identifies the Dell cache log, and provides the preserved Dell source and its checksum. The supplied Dell source reproduces that checksum locally.

Execution settings are recovered: CPUs 0–7, 48/72 GiB memory ceilings, MemorySwapMax=0, 48-hour timeouts, nice priority 10, build thread setting and flags, and Comparator's Bubblewrap/tmux context. The Dell cache log and the separate terminal CACHE EXIT CODE: 0 excerpt are distinguished. These items are no longer classified as entirely unavailable. See [RECOVERED_EVIDENCE.md](evidence/RECOVERED_EVIDENCE.md) for evidence classes and temporal qualifications.

## Genuine limits

Post-execution source/configuration checks and the current Lean binary hash are not contemporaneous attestation of every executable and file used during the experiment. A complete historical executable manifest and local exported-proof artifacts were not supplied. The newly recovered remote inspection results are supplied through the author's reconciliation documents; this audit did not independently connect to either machine.

The records cover one successful source build and one successful Comparator run. Peak memory was not measured; individual checker wall times were not recorded. These are limits of a verification record, not publication requirements for an unrelated benchmark. No rerun is needed merely to obtain such measurements.

The complete original Dell terminal capture and the earlier interrupted Comparator log are not supplied. The recovered Dell excerpts, cache log, and source checksum support the stated reuse observation; the interrupted run contributes no successful result.

The three-declaration difference between lean4lean (204,580) and con-leche/con-ron (204,583 each) remains unexplained. The manuscript preserves each checker's report without treating the totals as counts of distinct RH theorems or mathematical complexity.

## Author identity and remaining decisions

The author is Zoltán Gábor Molnár. The supplied affiliation is Department of Algebra and Geometry, Institute of Mathematics, Faculty of Natural Sciences, Budapest University of Technology and Economics, Budapest, Hungary. The intended public academic contact is molnar.zoltan.gabor@ttk.bme.hu. No ORCID was supplied.

The author has approved the scientific manuscript, including its formal-statement interpretation, recovered-evidence attribution, and AI disclosure.

1. Confirm the included, inspected five-page PDF is the author-approved export of the revised AMS source for deposit. No compilation log or exact source-to-PDF attestation is available. See [BUILD.md](BUILD.md).
2. Review the implemented mixed-license scope in [LICENSE-NOTES.md](LICENSE-NOTES.md), including the retained GPLv3 Dell source and generated-record exceptions. No new Apache grant for that preserved source is established.
3. Review the final public files, choose a fixed version, and approve the manual deposit package.

The manuscript does not assert identity of the original, readable, compact, and community formal environments, or identity with other researchers' proof exports. Machine verification and human mathematical understanding remain distinct.

The intended destinations are the author's GitHub repository and manual **Zenodo** deposit. The package retains the requested repository layout. Its scientific content is approved, the revised AMS PDF is included, and license scopes are documented. Manual Zenodo deposit awaits final confirmation of this PDF, public-file review, and version selection. The GitHub repository already exists; no push, release, upload, or DOI reservation has been performed.
