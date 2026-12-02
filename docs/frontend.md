# The frontend

Our own C++ frontend, built one stage at a time. Until every stage exists, the compile server
still hands each compile to clang-cl ([compile-server.md](compile-server.md)), so the quick
benchmark does not move while this is being built. Each stage is instead checked and measured on
its own, against clang, on the files the benchmark compiles.

| Stage | State | Checked against |
|---|---|---|
| Lexer: text to tokens | done | clang's raw token dump, token for token |
| Preprocessor: includes, macros, conditionals | next | `clang -E` and clang's preprocessed token dump |
| Parser and semantic analysis | not started | record layouts, mangled names, diagnostics |
| IR, then LLVM | not started | runtime behaviour, object files |

The target dialect is the one Unreal's clang-cl command lines select: C++20 with Microsoft
extensions and compatibility (`/std:c++20`, `-fms-compatibility-version=19.50`).

## The lexer (`src/lex`)

`lex_file(&tokens, text)` turns one file's text into an array of `Token`s, ending with an `Eof`.
It covers translation phases 1 to 3: backslash-newline splicing, comments, and the split into
preprocessing tokens. It does not run directives, expand macros or know keywords; that is the
preprocessor's job, and it works from these tokens.

A `Token` is 12 bytes: the byte offset and length of its span in the file, a kind, and flags.
It holds no pointer and no copy of its text, so a header's token array depends only on the
header's bytes. That is what will let the server lex each header once and share the result
between every translation unit that includes it.

The flags record what the preprocessor needs from the white space the lexer drops: whether the
token starts a line (directives), whether space precedes it (stringizing and `-E` output), and
whether its span holds a backslash-newline, in which case `token_spelling` gives the text with
those removed.

Things it handles that are easy to get wrong: a backslash-newline anywhere, including inside an
identifier, a number, an operator or the `//` that starts a comment; raw strings, where nothing
is spliced or escaped; ud-suffixes, where `"x"_s` and `"x"sv` are one token and `"x"FOO` is two;
preprocessing numbers such as `1'000`, `0x1p-3` and `1.2.3`; `0x1e+1` being three tokens under
Microsoft rules; digraphs and the `<::` exception; `#@`; and `^Z` ending the file.

### How it is checked

1. **Unit tests** (`tests/lex/test_lexer.cpp`, `lex.unit` in ctest) state the tokens and flags for
   small inputs covering each rule above, and lex random text to check that tokens stay in
   order and inside the file. Under ASan that run also shows the lexer never reads past the
   terminating zero.
2. **Comparison with clang** (`tools/lex/compare_with_clang.py`). clang lexes each file in raw mode
   (`clang -cc1 -dump-raw-tokens`), our `lex_dump` tool lexes the same file, and the script
   compares every token's kind, offset, length, start-of-line flag and backslash-newline flag.
   It needs clang 20 and the engine, so it runs on the benchmark machine and not in CI.

```bat
python tools\lex\compare_with_clang.py --lex-dump build\tests\lex\Release\lex_dump.exe --quick-cache bench-results\quick-cache\ucc
python tools\lex\compare_with_clang.py --lex-dump build\tests\lex\Release\lex_dump.exe --tree engine\Engine\Source\Runtime --bench 5
```

Results on the Alienware, clang 20.1.8, 2026-12-02:

| Files | Count | Tokens | Files that differ |
|---|---|---|---|
| Everything the 72 quick-benchmark compiles read (engine, MSVC and Windows SDK headers) | 4,273 | 6.1 million | 0 |
| All of `Engine/Source/Runtime` and `Engine/Source/ThirdParty` | 83,880 | 151.6 million | 0 of the 83,878 clang accepts |

Two third-party files in the second set are UTF-16, which clang refuses to read; see below.

### Speed

`lex_dump <list> --bench <n>` reads the files into memory, lexes them all `n` times on one thread
and reports the best pass.

| Files | Size | Tokens | Best pass | Rate |
|---|---|---|---|---|
| The 4,273 quick-benchmark files | 61 MB | 6.1 million | 0.11 s | 550 MB/s, 55 million tokens/s |
| The 83,880 Runtime and ThirdParty files | 1.15 GB | 151.7 million | 4.6 s | 250 MB/s, 33 million tokens/s |

The second set does not fit in the CPU's caches and its tokens fill 1.8 GB, so it runs at memory
speed. For scale: the 72 benchmark compiles read those 4,273 files, many of them once per
compile, and the same compiles cost clang-cl about 250 CPU seconds in total.

clang has no mode that only lexes, so there is no like-for-like clang number at this stage. The
first fair comparison comes with the preprocessor, against `clang -E`.

### Known differences from clang

Apart from the first, none of these occurred in the files compared. They are listed so nobody
has to rediscover them.

- **UTF-16 files.** clang stops with an error at a UTF-16 byte order mark. We do not look for
  one and would lex the bytes as they are. Two Perforce test files in the engine's ThirdParty
  folder are UTF-16; nothing in the build includes them.
- **Identifier characters outside ASCII.** C++ allows the Unicode XID_Start and XID_Continue
  sets. We use a coarse rule (letters in, the punctuation, symbol and space blocks out) until
  the real tables are generated. A code point we get wrong would become an identifier where
  clang reports an unknown character, or the reverse.
- **`\u{...}` and `\N{...}`** in identifiers are not recognised; `\uXXXX` and `\UXXXXXXXX` are.
- **A block comment closed by `*`, backslash-newline, `/`.** clang accepts it with a warning. We
  do not see that as the end of the comment.
- **Version-control conflict markers** (`<<<<<<<`). clang skips them to recover; we lex them as
  operators.
- **The leading-space flag** is not compared with clang yet, because clang does not compute it
  in the mode its raw dump uses. Unit tests cover it, and the preprocessor comparison will.

## Next: the preprocessor

Include resolution with Unreal's search paths and forced includes, `#if` evaluation, macro
definition and expansion (`__VA_OPT__`, `#@`, the Microsoft traditional-mode quirks clang-cl
emulates), `#pragma once` and include guards, and `__has_include` and the other built-ins. The
check is `clang -E` on the 72 benchmark compiles: our output tokens must equal clang's. That is
also the first stage with a number to hold against clang: CPU time to preprocess those 72 files.
Precompiled headers are a later concern: the plan is for the server's shared per-header results
to take their place.
