# Developing the frontend on Linux

The compiler's target is Windows, but most frontend work can be done on Linux: CI builds and
tests there, and the corpus of real editor compiles can be carried over and run there.

## Build and test

```sh
cmake --preset ninja-release -DCMAKE_CXX_COMPILER=clang++
cmake --build build/ninja-release
ctest --test-dir build/ninja-release
```

On 4 cores the build takes under a minute. `ctest` includes `lint.no_heap` and
`lint.plain_data`.

## IR cases

```sh
python3 tools/ir/gen_ir_cases.py --sema-dump build/ninja-release/tests/sema/sema_dump \
    --clang <llvm 20>/bin/clang++ [--only <name>]
```

This checks each case in `tests/ir/cases` against clang by compiling and running both. Off
Windows, both modules are retargeted to the host (see the script), and the modules we write are
byte for byte the same as on Windows. With clang 20 (LLVM's Linux release), all but the cases in
`HOST_DIFFERENCES` are checked in full; older clangs skip a few more.

## The corpus on Linux

The corpus (`tools/sema/corpus.py`) runs our frontend on a sample of the editor build's
compiles. Those compiles read MSVC STL, Windows SDK and UBT-generated headers, which a Linux
machine does not have, so the inputs are packed once on Windows and unpacked elsewhere:

1. On Windows, after `corpus.py jobs` and `run`: `corpus.py pack`. `sema_dump --deps` lists every
   file each job reads. Those files, except the engine's own files that git tracks at the pinned
   commit, go into `corpus-inputs-<engine sha>.tar.gz` with the job files, predefines,
   `results.json` and `manifest.json`.
2. On Linux, with an engine clone at the same commit:

   ```sh
   python3 tools/sema/corpus.py --work /tmp/corpus unpack corpus-inputs-*.tar.gz* --engine ~/UnrealEngine
   python3 tools/sema/corpus.py --work /tmp/corpus run \
       --sema-dump build/ninja-release/tests/sema/sema_dump --windows-root /tmp/corpus/root
   python3 tools/sema/corpus.py diff /tmp/corpus/expected-results.json /tmp/corpus/results.json
   python3 tools/sema/group_compile_errors.py /tmp/corpus/results.json report.md
   ```

Files keep their Windows paths, with drive `X:` under `<work>/root/X`. `--windows-root` makes the
frontend read paths by Windows rules: case folded, `\` accepted, and drive letters mapped under
the root.

## Licensing of the corpus inputs

- This repository is public. No engine code, generated headers or Microsoft headers go here.
- The engine fork is visible to Epic's GitHub organization, so Microsoft's headers stay out of
  it too.
- The packed inputs are kept in a separate private repository for internal use only.
- LLVM's headers are Apache 2.0 with the LLVM exception, so they are fine anywhere.
