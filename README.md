# Jooballin developer tools

Tools for building large C++ projects, made to be fast. Each tool has its own folder, with its own documentation, build
and tests.

| Folder | What it is |
|---|---|
| [JCC](JCC/README.md) | The Jooballin C Compiler: a C and C++ compiler and build scheduler for 64-bit Windows. It builds CMake projects, Visual Studio projects and Unreal Engine. |

## Getting JCC

Download `JCC-Win64.zip` from the [latest release](https://github.com/EricLeeFriedman/UnrealCompiler/releases/latest), then follow
[Getting started](JCC/README.md#getting-started).

## Working in this repository

Work inside the folder of the tool you are changing: its commands and paths start there. For the compiler:

```
cd JCC
python build.py all
```

- `.github/` has the CI of every tool, because GitHub reads it only from here.
- `docs/` has two pages from when the compiler was called UnrealCompiler. Projects that still use the old name read them at that
  address. All other documentation is in the tool's folder.

## License

Each tool's folder has its license. JCC is under the [MIT license](JCC/LICENSE.md).
