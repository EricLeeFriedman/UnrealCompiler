# Share-inline A/B on a Ryzen 9 5900X desktop (12 cores, 64 GB): unity BlankCpp editor build (2026-12-13)

## Setup

- **Code:** origin/main a69795b, built from the worktree `D:\Dev\uc-main`.
- **Our compiler:** the `vs-shipping` preset, Release with `UC_LTO` (/GL + /LTCG). ctest passes 19/19.
- **Build:** BlankCppEditor Win64 Development, unity. The actions are UBT's export with `-NoDebugInfo`,
  everything local: 1,692 compiles of ours, 106 PCH/C files kept as UBT wrote them, 1,931 links.
- **Command:** `full_build.py plan [--share-inline]`, then `build --fallback --jobs 12`, then `check`.
  `--jobs 12` matches UBT's "one process per physical core" on this machine.
- **LLVM step:** stock LLVM 20.1.8 `clang.exe -O2`.
- **Tooling:** main's, plus two pieces from the unmerged `claude/project-thread-hm0r9d` branch: the
  `backend_or_clang_cl` fallback (a module LLVM rejects goes to clang-cl) and the frontend watchdog.
  Nothing else from that branch: its compiler fixes are not in this build.

## Results

| | Baseline | --share-inline |
|---|---:|---:|
| Whole build command, wall (frontend pass + share step + build) | 1,462 s | 1,427 s |
| Frontend pass, wall | 284 s | 284 s |
| ucc-build (LLVM, clang-cl fallbacks, links), wall | 1,133 s | 1,063 s (−6.1%) |
| Frontend CPU | 3,150 s | 3,224 s |
| **LLVM CPU (1,684 modules)** | **11,754 s** | **10,930 s (−7.0%)** |
| clang-cl CPU (8 fallbacks + 106 PCH/C) | 881 s | 881 s |
| Link CPU | 798 s | 805 s |
| Files that fell back to clang-cl (frontend) | 8 (1 frontend failure) | 8 |
| Modules LLVM rejected (went to clang-cl) | 2 | 2 |
| Links failed | 223 | 224 (adds Slate) |
| Undefined-symbol errors (lld stops at 20 per link) | 854 | 837 |
| Duplicate-symbol errors | 4 | 14 |
| Editor start | not run: links failed* | not run: links failed* |

\* `check` exits at once with 0xC0000139 (entry point not found). The DLLs that did link don't
match the stale ones from earlier builds. So the editor neither started nor crashed: it never
got that far.

Share-inline groups: 95 DLL/EXE links with more than one module of ours, 822 modules in all.
The share step runs inside `full_build.py`, serially, between the frontend pass and ucc-build. It
adds about 35 s of wall time, which ucc-build's wall time doesn't include. Net saving on the whole
command: 35 s (2.4%).

## Findings

1. **share_groups found 0 groups on the unity build.** UBA's import-library step,
   `UbaObjTool.exe /LIB ... /DEF`, lists only the `.lib` it makes, not an `.exp`. So every module
   looked like it was read by two links and was excluded. Fixed in the commit that adds this page:
   `share_groups` now skips links whose response has `/DEF` or whose tool is UbaObjTool. The first
   --share-inline run (0 groups) was discarded; the table shows the run after the fix.
2. **Share-inline adds 10 duplicate symbols and one failed link (Slate).** Every one is
   `TSizedHeapAllocator<32, FMemory>::ForAnyElementType::ResizeAllocation`: the owner module's
   `weak_odr` copy (Module.Slate.5, Module.Chaos.18, ...) against the same name in
   `UnrealEditor-Core.lib`, which exports it.
   - **It is not the clang-cl fallback.** None of the modules involved fell back.
   - **The cause is the frontend.** At a69795b, modules outside Core define their own
     `linkonce_odr` copies of a function Core's DLL exports, where clang-cl would import it.
     - Without sharing, every module keeps a comdat copy and nothing pulls Core.lib's member.
     - With sharing, the other modules' copies become `available_externally`. Where LLVM doesn't
       inline them, they leave a reference that the import library can satisfy, so its member is
       pulled next to the owner's copy.
   - The fix belongs in the frontend (import members of extern-template dllimport instances, PR
     444 on main). A guard in the share step would need every other DLL's export list before any
     link has run.
3. **The baseline's 223 failing links are mostly compiler fixes a69795b didn't have yet.** The most
   frequent undefined symbols:
   - `TThreadSingleton<...>::GetTlsSlot` imports
   - `basic_ostream::sentry` members
   - `_mm_pause`
   - `/DEFAULTLIB` runtime symbols: `_load_config_used`, `_DllMainCRTStartup`, `memset`, `atexit`
   - members of `extern template` dllimport classes

   Main has since fixed several of these (PRs 440, 441, 444, 447, 448). A fresh build at main
   decides which fixes from `claude/project-thread-hm0r9d` still need porting.

## What was thrown away

- An earlier attempt's baseline. My branch's `corpus.py` wrote a `deplib` job line that main's
  `sema_dump` rejects, so all 1,692 frontends failed and the whole build ran as clang-cl under
  ucc-build: 2,758 s wall at --jobs 12, against 3,894 s for UBT's own clang-cl build.
- A `--share-declare-over 30` run. A leftover script from that attempt ran it at the same time as
  a baseline, so neither measured anything. The baseline above was rerun alone afterwards.
- A baseline run where a lingering `UnrealEditor-Cmd.exe` held DLLs open: 679 "permission denied"
  link errors.

## Raw data

On a Ryzen 9 5900X desktop (12 cores, 64 GB): `bench-results/ab-base` and `bench-results/ab-share` (`build.json`,
`build-report.json`, `frontend-report.json`, `build.log`, `check.json`), and
`bench-results/ab-times.txt`.
