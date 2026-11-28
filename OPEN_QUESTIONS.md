# Scientific qualifications and publication status

## Evidence now reconciled

The recovered record establishes the original Spark logs' agreement with the inspected copies through matching SHA-256 values. It confirms the source revision and Comparator-configuration equality in the preserved Spark directories after execution, supplies the post-experiment software identities and Lean executable hash, identifies the Dell cache log, and provides the preserved Dell source and its checksum. The supplied Dell source reproduces that checksum locally.

Execution settings are recovered: CPUs 0–7, 48/72 GiB memory ceilings, MemorySwapMax=0, 48-hour timeouts, nice priority 10, build thread setting and flags, and Comparator's Bubblewrap/tmux context. The Dell cache log and the separate terminal CACHE EXIT CODE: 0 excerpt are distinguished. These items are no longer classified as entirely unavailable. See [RECOVERED_EVIDENCE.md](evidence/RECOVERED_EVIDENCE.md) for evidence classes and temporal qualifications.

## Genuine limits

Post-execution source/configuration checks and the current Lean binary hash are not contemporaneous attestation of every executable and file used during the experiment. A complete historical executable manifest and local exported-proof artifacts were not supplied. The newly recovered remote inspection results are supplied through the author's reconciliation documents; this audit did not independently connect to either machine.

The records cover one successful source build and one successful Comparator run. Peak memory was not measured; individual checker wall times were not recorded. These are limits of a verification record, not publication requirements for an unrelated benchmark. No rerun is needed merely to obtain such measurements.

The complete original Dell terminal capture and the earlier interrupted Comparator log are not supplied. The recovered Dell excerpts, cache log, and source checksum support the stated reuse observation; the interrupted run contributes no successful result.

The three-declaration difference between lean4lean (204,580) and con-leche/con-ron (204,583 each) remains unexplained. The manuscript preserves each checker's report without treating the totals as counts of distinct RH theorems or mathematical complexity.

## Author identity and publication decisions

The author is Zoltán Gábor Molnár. The supplied affiliation is Department of Algebra and Geometry, Institute of Mathematics, Faculty of Natural Sciences, Budapest University of Technology and Economics, Budapest, Hungary. The intended public academic contact is molnar.zoltan.gabor@ttk.bme.hu. The published Zenodo record lists ORCID 0000-0001-7870-0179.

The author has approved the scientific manuscript, including its formal-statement interpretation, recovered-evidence attribution, and AI disclosure.

The implemented mixed-license scope is recorded in [LICENSE-NOTES.md](LICENSE-NOTES.md), including the retained GPLv3 Dell source and generated-record exceptions. No new Apache grant for that preserved source is established. The final public files and deposit package were reviewed before publication.

The manuscript does not assert identity of the original, readable, compact, and community formal environments, or identity with other researchers' proof exports. Machine verification and human mathematical understanding remain distinct.

The author's GitHub repository and [manual Zenodo deposit](https://zenodo.org/records/24615971) contain the approved scientific content. The five-page AMS PDF remains in GitHub and was deposited separately from the reproducibility ZIP. Zenodo published the record on 28 November 2026 under DOI `10.5281/zenodo.24615971`. The published ZIP is fixed at an earlier Git commit and does not include this later DOI metadata update.
