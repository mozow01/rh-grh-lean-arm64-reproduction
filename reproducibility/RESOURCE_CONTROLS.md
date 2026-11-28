# Recovered execution settings and portable controls

The recovered terminal record specifies logical CPUs **0–7** for both Spark runs, with **48 GiB** for source compilation and **72 GiB** for Comparator. The systemd strings are MemoryMax=48G and MemoryMax=72G; systemd interprets G on a 1024 basis. Both runs used MemorySwapMax=0, a 48-hour timeout, and nice priority 10. The source build additionally used LEAN_NUM_THREADS=8 and lake build --fail-fast --no-ansi. See [systemd resource controls](https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html).

Comparator ran in a separate clean checkout using Bubblewrap, under an Ubuntu AppArmor profile, within a persistent tmux session. The author reports no Docker containers created for verification. These are recovered execution details; the main logs themselves do not print the scope properties. The limits are not measured peaks.

The reconstructed [ARM64 script](scripts/reproduce-arm64.sh) incorporates the recovered limits and command settings. Set RH_CPU_SET=0,1,2,3,4,5,6,7 to reproduce the recorded affinity on a suitable machine. A portable run may select a different eight eligible logical CPUs explicitly; the script checks availability. The thread environment setting is applied to build mode only because the recovered Comparator record does not separately specify it.

Set WORKDIR for new output and LEAN_BIN_DIR to a preinstalled Lean 4.35.0 binary directory. Each mode creates a new checkout and output directory. Cache preparation is separate from source-build timing. Comparator mode does not prefill Mathlib's cache, reflecting dependency compilation in the recorded retry.

Run the Comparator procedure inside an existing persistent tmux session if reproducing that execution context. The script does not create a session or change AppArmor policy. Working Bubblewrap permissions, systemd user scopes, cgroup memory/swap controls, and the pinned toolchain are prerequisites. No packages or persistent service changes are made by the script.

These procedures are reconstructed from recovered settings, not byte-for-byte historical shell wrappers. They have been syntax-checked only. Future raw output should remain private until reviewed for publication.
