# Cached theorem reuse on the Dell

The recovered evidence combines the inspected cache log, supplied terminal excerpts, and reported post-experiment inspection of the laptop repository and demonstration. The complete terminal capture was not supplied. See [evidence classes](../evidence/RECOVERED_EVIDENCE.md).

Environment: Dell Latitude 7390 2-in-1, x86-64, approximately 14 GiB usable RAM. The recovered repository inspection confirms [community revision](https://github.com/leanprover-community/riemann-hypothesis/tree/7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc) `7c4ccbd64d02774b0a5b40a5f923f5b7a18e8abc` and `leanprover/lean4:v4.37.0-rc1`. This is a supplied post-experiment observation, not a new remote inspection by this audit.

[RH_Dell_Demo.lean](RH_Dell_Demo.lean) transcribes the recovered source including its comments. Its locally computed SHA-256 is `75e1ad40c7c725503ae2318d8c56a8419a7d2826feb5295136c8a0ef574fe06b`, exactly matching the reported preserved-file hash.

The [cache log](../evidence/cache-download.log) is now identified as the Dell preparation record. It shows Mathlib cache availability, Tau Ceti preparation, 802 mapped RH modules, no missing modules, and unpacking. Its last line announces the no-build check. The separate recovered contemporaneous terminal excerpt records:

```text
CACHE EXIT CODE: 0
```

The excerpt is quoted here, not inserted into the cache log.

The recovered reuse command was:

```sh
time timeout 15m lake env lean RH_Dell_Demo.lean
```

[theorem-output.txt](theorem-output.txt) contains the two supplied query-output lines. [result.json](result.json) records 28.319 seconds and exit code 0, with their provenance. The timing excludes cache acquisition.

Importing Main makes the cached theorems available. The new theorem refers to the imported RH constant; this demonstrates reuse without freshly checking the complete imported proof. The [portable script](../reproducibility/scripts/reproduce-dell.sh) reconstructs a future repeat and was not executed in preparing this package. No binary cache is included.
