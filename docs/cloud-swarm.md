# Working on the frontend from Linux cloud threads

What a cloud thread can do today, what it needs from a Windows PC to go further, and how
several threads get their changes merged without stepping on each other. Written from a pilot
run on 2026-12-07.

## 1. What works in a cloud container today

- **Build and test.** `cmake --preset ninja-release -DCMAKE_CXX_COMPILER=clang++` and
  `cmake --build build/ninja-release` take about 16 s on 4 cores. `ctest` passes (19 tests,
  including `lint.no_heap` and `lint.plain_data`). Linux is already a CI target.
- **IR cases.** `python3 tools/ir/gen_ir_cases.py --sema-dump build/ninja-release/tests/sema/sema_dump --clang <llvm 20>/bin/clang++ [--only <name>]`
  checks cases against clang by running them. Off Windows, both modules are retargeted to the
  host (see the script). The modules written are byte for byte the same as on Windows. With the
  pinned clang 20 (LLVM's Linux release from GitHub), all but the 4 cases in `HOST_DIFFERENCES`
  are checked in full; Ubuntu's clang 18 skips 10 more.
- **Engine source.** The private engine fork at the pinned commit can be attached and cloned
  (3.4 GB).
- **Network.** The default cloud environment reaches GitHub only, including release assets.
  `aka.ms`, `download.visualstudio.microsoft.com`, `cdn.unrealengine.com`, NuGet/.NET and package
  managers are refused. So `Setup.sh`, xwin-style MSVC/SDK downloads and UBT can't run there
  unless the environment's allowed hosts are widened.

What a cloud thread **can't** do yet is reproduce corpus results. The jobs read MSVC STL,
Windows SDK and generated headers, which aren't in the container.

## 2. The corpus input package (made once on a Windows PC)

### What goes in

For the sampled compiles (`bench-results/corpus/jobs.json`):

1. **Every file the compiles open that isn't tracked in the engine fork at the pinned commit.**
   That covers the generated headers (`Intermediate/.../UHT`, `Definitions*.h`, the quick cache's
   `Gen` folders), files that `Setup.bat` downloads (gitdeps), the MSVC 14.50 `include` folder,
   the Windows SDK 10.0.22621 `Include/{ucrt,shared,um,winrt}`, and LLVM 20's
   `lib/clang/20/include`. Engine files tracked in git are left out, because the cloud clones the
   fork itself.
2. **The job files and predefines**, with each absolute root swapped for a placeholder:
   `{ENGINE}`, `{MSVC}`, `{SDK}`, `{LLVM}`, `{WORK}`.
3. **`manifest.json`**: engine commit, MSVC/`cl.exe`/SDK/LLVM versions, the corpus's
   `results.json` (the expected status and reasons for each job), and SHA-256 of the archive.

The list of opened files comes from running `clang-cl /showIncludes -E` once per job with the
job's own flags. That's about 2,800 runs, a few minutes at 16 at a time.

### Steps for the Ryzen 9 5900X thread (which already has the corpus)

1. Add `corpus.py pack`. It does what's listed above, writes
   `bench-results/corpus/pack/{files/,jobs/,manifest.json}`, and zips it to
   `corpus-inputs-<engine short sha>-<date>.tar.zst`.
2. Upload it as a release asset on a **new private repository owned by Eric**, for example
   `EricLeeFriedman/uc-corpus-inputs`. Use the REST release API: an asset can be up to 2 GB.
   Don't put it here or in the engine fork (see licensing below).
3. Add `corpus.py unpack --root <dir>`, which fills in the placeholders for a Linux root.

### What the frontend needs to read it on Linux

The job paths and the `#include` spellings are Windows ones: drive letters, `\`, and names
whose case doesn't match the file on disk (the SDK has many of these). `src/pp/file_tree.cpp`
turns on Windows rules with a compile-time `kWindows`. This needs to become a runtime choice
(say `sema_dump --windows-paths <root>`) that folds case, accepts `\`, and maps `X:` to
`<root>/X`. It's a small change, because the tree already lists directories and compares
folded names itself.

### Size

This is an estimate until the PC measures it. The MSVC include folder is about 40 MB and the
SDK's four include folders about 300 MB. Only the headers actually opened are kept. Together
with the generated headers, the archive should be 100 to 300 MB compressed. That's well within
a release asset's limit and quick to download into each container.

### Licensing

- **This repository is public.** No engine code, generated headers, or Microsoft headers may
  go here.
- **The engine fork is visible to every member of Epic's GitHub organization.** Epic's EULA
  allows engine code there. Microsoft's headers would then reach thousands of people, which is
  redistribution, so keep them out of it.
- **MSVC and Windows SDK headers aren't on Microsoft's "distributable code" lists.** A private
  repository that only Eric and his own sessions can read is internal use of his licensed
  copy, which is the usual reading. Eric decides whether he accepts that. The cleaner
  alternative is to widen the cloud environment's allowed hosts to Microsoft's download hosts,
  so that each container fetches the headers itself under Eric's license (as xwin does). That
  takes an environment change and pins versions through the VS manifest.
- LLVM's headers are Apache 2.0 with the LLVM exception, so they're fine anywhere.

## 3. Getting many threads' changes merged

### Facts about this repository (checked 2026-12-07)

- It's public and owned by a user account. Actions on GitHub's standard runners are free for
  public repositories. The account can run 20 jobs at once, and CI is 8 jobs (4 Windows, 4
  Linux) taking about 1.5 minutes. So two PRs' CI can run at the same time, and a third waits a
  minute or two.
- **Merge queue isn't available.** It needs a repository owned by an organization (any public
  one, or a private one on Enterprise Cloud). Moving the repository to a free organization would
  enable it.
- Auto-merge was off and `main` had no branch protection. CI now runs on every PR and ends in one
  job, **CI passed**, which succeeds when every build passed or none was needed (a change only
  to `docs/` or `tools/` skips the builds). That is the check for `main` to require.

### Recommended setup

1. **Turn on auto-merge, and protect `main` so "CI passed" must pass.** Each thread then calls
   the auto-merge endpoint as soon as it opens its PR, and GitHub merges it when CI is green.
   That's the project rule, with no thread polling for it.
2. **Require branches to be up to date before merging,** or move to an organization and use the
   merge queue. With 2 to 4 threads, "up to date" plus each thread merging `origin/main` into
   its branch (no force-push) is enough. Past that, the queue saves wasted CI runs.
3. **No shared case file.** IR cases are a file each (`tests/ir/cases/<name>.case` and the
   recorded `<name>.ll`), gathered by CMake, so a PR that adds cases touches only new files.
   (They used to be one `ir_cases.txt` and a 2.7 MB generated `ir_cases.inc` that 24 of the last
   40 commits changed.) The sema case tables could follow if they become a conflict too.
4. **One owner for each failure bucket.** The corpus report ranks failures by reason and by
   place (file:line). The coordinator gives each thread one bucket, and the thread records its
   claim as a GitHub issue labelled `corpus-bucket`, assigned and linked from its PR. Nobody else
   works on a bucket that has an open claim. Buckets go by the source place, not by frontend
   file, because most fixes land in `sema_*.cpp` and `ir_emit.cpp` either way, and conflicts
   there are small when PRs stay small.
5. **Small PRs, merged often.** A PR fixes one bucket and adds its cases. Before pushing, the
   thread merges `origin/main` and reruns ctest and the IR cases.
6. **Measure on one machine.** Corpus numbers in PR descriptions come from whoever holds the
   package. Until the cloud has it, the 5900X desktop reruns the corpus after each batch of merges and
   posts the new ranking for the coordinator to hand out.

### How many threads

Start with **3 cloud threads plus the 5900X desktop** once the package and the per-file IR cases
exist, then go to 5 if fewer than one PR in five needs a manual merge. The limits are review
attention on `ir_emit.cpp` and `sema_*.cpp`, and how fast the corpus can be re-ranked, not CI.
