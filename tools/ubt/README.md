# tools/ubt

How UBT will send compiles to our server, in three steps that each work on their own:

1. **Pose as clang-cl (no engine changes).** Select UBT's Clang toolchain for Win64 in
   `BuildConfiguration.xml` and point it at a folder where `clang-cl.exe` is our driver shim and
   the linker is the real one. Exact config keys to be checked against the pinned 5.8 UBT.
2. **Custom toolchain (C#).** Subclass the Windows toolchain so actions carry PCH relationships,
   module and include paths, letting the server build snapshots before the TUs that need them.
3. **Custom executor.** Hand the whole action list to the server in one message, so no process
   is spawned per action.

Empty until M1.
