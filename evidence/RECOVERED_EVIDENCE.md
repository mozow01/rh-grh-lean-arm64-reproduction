# Recovered evidence and reconciliation

This record integrates the author's supplied documents “Complete the evidence record and finalize a concise mathematical verification note” and “Final Evidence Reconciliation — RH/GRH Verification”. They provide recovered execution details, terminal excerpts, and results of post-experiment inspections. No separate ADDITIONAL_EVIDENCE.txt or complete raw terminal capture was present in this review workspace. The records below faithfully transcribe the supplied information; they are not newly generated terminal logs.

## Evidence classes

- **L:** information read directly from the preserved experiment-log copies.
- **T:** recovered contemporaneous terminal information supplied in the reconciliation documents.
- **R:** results of post-experiment machine inspection reported in those documents.
- **O:** current read-only inspection or hash calculation performed on the files available to this audit.
- **I:** conclusions inferred from the combined evidence and pinned implementation.

R records are not inspections performed remotely by this audit. Hash agreement confirms file identity through the reported comparisons; it does not authenticate the complete historical environment.

## Original log integrity

| Preserved original log | SHA-256 |
|---|---|
| rh-build.log | `a11364f955bbeaa27668517bf489e88b8313d0213445fde3233a21928d387fee` |
| comparator-retry.log | `9e001df86e1d7319b780e412538b8fd61be517e08dc4f84506dc1972cade93e3` |

The author reports these same values from the original Spark and the corresponding Dell copies (R). Current calculation on the inspected private copies agrees exactly (O). Their byte-for-byte agreement is established through this SHA-256 comparison. These original hashes do not describe the sanitized public logs; their separate hashes appear in [EVIDENCE.md](EVIDENCE.md).

## Preserved Spark sources and software

Both preserved Spark working directories report commit `72fead102f663d5c7a407964a13dc0cf9d977207` (R). Their Comparator configurations compare equal with cmp; their SHA-256 is `af227d4d6a09bd1449d297a745a7a28d1ecd22ecf85ec62deb2825bd0f164304` (R). That hash matches the locally inspected and publicly packaged configuration (O). The compact project pins Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (O), also visible in the Comparator log (L).

| Post-experiment observation (R) | Value |
|---|---|
| Machine / architecture | NVIDIA DGX Spark / AArch64 |
| Operating system | Ubuntu 24.04.4 LTS |
| Kernel | Linux 6.17.0-1018-nvidia |
| CPU | 20 ARM cores, including Cortex-X925 and Cortex-A725 |
| Lean version / commit | 4.35.0 / `eb6cafb7290e8bd5f2937522d8d804f58f02bafc` |
| Lake | `5.0.0-src+eb6cafb` |
| Bubblewrap | 0.9.0 |
| Currently installed Lean SHA-256 | `72d674b469a5732f69b4d6408c215040c227cc25b4c6b7c7826c16fe19e088b3` |

The current Lean hash is a reported post-experiment binary identity. It was not recomputed here, and no contemporaneous complete executable manifest exists. No remote machine connection or Lean/Lake invocation was made in this audit.

## Recovered execution settings (T)

| Setting | Source build | Successful Comparator |
|---|---|---|
| Eligible logical CPUs | 0–7 | 0–7 |
| Resource scope | systemd-run --user --scope | systemd scope; limit settings supplied |
| MemoryMax | 48G (48 GiB) | 72G (72 GiB) |
| MemorySwapMax | 0 | 0 |
| Timeout | 48 hours | 48 hours |
| Nice priority | 10 | 10 |
| LEAN_NUM_THREADS | 8 | Not separately specified in the recovered record |
| Core command | `lake build --fail-fast --no-ansi` | `lake comparator --paranoid` |
| Execution context | Mathlib artifacts prepared in advance | Separate clean checkout; Bubblewrap; persistent tmux session |

The build wrapper piped output through tee and recorded the original process status through PIPESTATUS. Bubblewrap was used with an Ubuntu AppArmor profile. The author reports no Docker containers created for verification. These recovered settings are not measurements of resource consumption. Exact private paths and transient identifiers are omitted.

## Dell inspection and terminal evidence

The recovered laptop inspection reports community commit `7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc`, toolchain `leanprover/lean4:v4.37.0-rc1`, and demonstration-source SHA-256 `75e1ad40c7c725503ae2318d8c56a8419a7d2826feb5295136c8a0ef574fe06b` (R). The [packaged source](../dell-experiment/RH_Dell_Demo.lean), transcribed with its supplied comments and trailing newline, reproduces that hash exactly (O).

The previously unattributed [cache-download.log](cache-download.log) is identified by the recovered account as the Dell cache-preparation log. Its directly inspected content records Mathlib cache availability, Tau Ceti preparation, 802 mapped RH modules, no missing modules, and unpacking (L). Its final line announces the no-build check. The separate contemporaneous terminal excerpt supplies the outcome (T):

```text
CACHE EXIT CODE: 0
```

That line is not appended to the original or public cache log. The core command `time timeout 15m lake env lean RH_Dell_Demo.lean`, the two theorem-query outputs, 28.319 s, and exit 0 are recovered terminal evidence (T). The execution demonstrates cached import and reuse, not fresh checking of the entire imported proof.

## Remaining scope

No measured peak memory, individual checker timings, or contemporaneous complete executable manifest is available. Local exported-proof files were not supplied, so no identity with other researchers' exports is claimed. These limits are documented without requiring a new hardware study. The earlier interrupted attempt remains excluded from the successful results.
