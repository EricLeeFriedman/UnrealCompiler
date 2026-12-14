# tools/ubt

How UBT sends compiles to our server. Three steps, each usable on its own; step 1 is done.

## 1. Pose as clang-cl, no engine changes (done)

Checked against the pinned 5.8.4 UBT source:

- `-Compiler=ClangCustom` makes UBT take its Clang toolchain from the `LLVM_CUSTOM_PATH`
  environment variable and nowhere else (`MicrosoftPlatformSDK.FindToolChainInstallations`).
- UBT identifies that toolchain by the **file version** of `<path>\bin\clang-cl.exe`, and requires
  an x64 executable (`AddClangToolChain`). Our shim is built with a version resource of 20.1.8.
- From the same folder UBT uses `bin\lld-link.exe` as the linker, `lib\clang\20\include` as a
  system include path and `lib` for runtime libraries (`VCEnvironment`).
- A compile action is `clang-cl.exe @<response file>`, run in the engine's `Source` folder
  (`VCCompileAction`). The shim forwards that command line untouched, so it needs no knowledge of
  clang-cl flags or response files.

`install-toolchain.ps1` builds such a folder at `<repo>\ucc-toolchain`:

```powershell
powershell -ExecutionPolicy Bypass -File tools\ubt\install-toolchain.ps1          # create or refresh
powershell -ExecutionPolicy Bypass -File tools\ubt\install-toolchain.ps1 -Check   # report only
```

It copies the built shim and server in, copies the real `lld-link.exe`, links `lib` to the real
LLVM `lib` with a junction and writes `ucc.cfg`. Run it again after every rebuild.

To build through it: set `LLVM_CUSTOM_PATH` to the folder and pass
`-Compiler=ClangCustom -CompilerVersion=20.1.8 -NoUBA`.
The benchmark's `ucc` toolchain does exactly that.

With `-Frontend`, the shim compiles each `.cpp` file to its object with our frontend and LLVM
itself, and gives clang-cl the rest (PCH creation, C files, anything ours cannot complete), so
stock UBT builds through our frontend with only the compiler swapped. `frontend_check.py` checks
its objects against `tools/bench/full_build.py`'s. See
[docs/build-scheduler.md](../../docs/build-scheduler.md#our-frontend-in-a-stock-ubt-build).

`passthrough_check.py` verifies that outputs through the server match a direct compile and measures
the overhead per compile. See [docs/compile-server.md](../../docs/compile-server.md).

ClangCustom differs from `-Compiler=Clang` in two places in UBT, both at link time
(`VCToolChain.AppendLinkArguments`), so compare `ucc` against the `clang-custom` benchmark
toolchain, not against `clang`.

## 2. Custom toolchain in UBT (C#), not started

Subclass the Windows toolchain so actions carry PCH relationships, module and include paths,
letting the server build snapshots before the TUs that need them. This is also what lets MSVC
`cl.exe` actions go through the server.

## 3. Build scheduler (`ucc-build`), in use

`tools/engine/install-ucc.ps1` adds a small executor to UBT (and `Compiler=Ucc`) that finds our package
([docs/packaging.md](../../docs/packaging.md)) and hands every build's actions
to `ucc-build`, which takes the whole action list of a build from UBT's `-WriteOutdatedActions` export,
works out groups of translation units with identical settings, PCH use and priorities, and runs
the actions itself. With `--server` it sends every compile to the compile server, which still
runs the command UBT wrote; handing groups to our frontend there is what comes once it writes
object files. `compare_with_ubt.py` times it against
UBT's own executor on the same action file, and `build_report.py` summarises where a run's time
went from its `--report` file. See
[docs/build-scheduler.md](../../docs/build-scheduler.md).
