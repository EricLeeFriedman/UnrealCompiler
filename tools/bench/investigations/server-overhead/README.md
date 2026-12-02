# Server overhead investigation scripts

Throwaway scripts from the compile server overhead investigation of 2026-12-01 and 02. The
findings are in [docs/compile-server.md](../../../../docs/compile-server.md#measured-overhead-open-question).
They are kept so the investigation can resume from where it stopped. They are not tests and
nothing runs them automatically.

All of them need Windows, the installed `ucc-toolchain`, and (except `tiny.py`) a quick-mode
capture of `ucc` in `bench-results/quick-cache/ucc` (run `tools\bench\bench.bat quick
--toolchains clang-custom,ucc` once). Run them with the engine's Python, for example
`engine\Engine\Binaries\ThirdParty\Python3\Win64\python.exe tools\bench\investigations\server-overhead\ab.py 5 6 0,1,2`.

| Script | What it does |
|---|---|
| `ab.py REPS JOBS INDEXES MODES` | Replays sample actions of the ucc capture, alternating modes, pinned like quick mode, and prints wall, CPU, page faults and user/kernel split per batch. `INDEXES` picks sample actions (`0,1,2`). Modes: `direct` (real clang-cl), `server` (shim and server), `direct_nw` (direct with `CREATE_NO_WINDOW`), `direct_delay` (direct, each start delayed 50 ms), `direct_shared` (direct, all compiles in one job). `server1` and `server2` needed a temporary server build that read `UCC_EXP` (1 = skip the server's job, 2 = opt children out of power throttling); that code was removed. Environment: `AB_MASK` (affinity, hex, default 0xFFF), `AB_NOSAMPLE=1` (skip the clock sampler, which itself adds load). |
| `tiny.py N JOBS REPS` | Startup cost: N compiles of a one-line file, direct vs server, with the CPU split into clang-cl (`child_cpu_ms_total`), server process and shims. |
| `diag.py` | Starts one compile each way and compares the running clang-cl processes: environment, command line, working directory (read from the PEB), priority, memory and I/O priority, affinity, power throttling and mitigation policies. |
| `identical.py CAPTURE REAL_CLANG [N]` | Compiles N sample actions with the real clang-cl and through the shim and compares every output byte for byte. |
