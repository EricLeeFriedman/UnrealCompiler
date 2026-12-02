# The frontend

Our own C++ frontend, built one stage at a time. Until every stage exists, the compile server
still hands each compile to clang-cl ([compile-server.md](compile-server.md)), so the quick
benchmark does not move while this is being built. Each stage is instead checked and measured on
its own, against clang, on the files the benchmark compiles.

| Stage | State | Checked against |
|---|---|---|
| Lexer: text to tokens | done | clang's raw token dump, token for token |
| Preprocessor: includes, macros, conditionals | done | `clang -E`, token for token |
| Parser and semantic analysis | next | record layouts, mangled names, diagnostics |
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

## The preprocessor (`src/pp`)

`pp_begin` starts a translation unit from a `PpOptions` (working directory, main file, include
directories, forced includes, predefined macros) and `pp_next` returns its tokens one at a time,
macros expanded and directives carried out. It follows clang 20 in clang-cl mode, including the
Microsoft behaviours clang-cl copies: a comma is dropped before an empty `__VA_ARGS__` with or
without `##`, a lone comma that came from a macro argument does not separate arguments, `#@`
makes a character constant, `__pragma(...)`, `#pragma push_macro`, and quoted includes that are
searched for in the directory of every including file.

### What is shared between translation units

A `PpSession` outlives the translation units and holds what does not depend on them:

- **The directory cache** (`file_tree.h`). A directory is listed once; every later "does this
  file exist" is a hash lookup. A node's index is the file's identity, which is what
  `#pragma once` compares.
- **Each file, prepared once** (`pp_prepare.cpp`). The file is lexed, its identifiers are
  interned, its directives are found, every `#if` is linked to its `#elif`, `#else` and
  `#endif` so a skipped block is one jump, and each `#define` line is parsed so its body's
  parameters are already marked. Defining a macro in a translation unit is then storing three
  numbers, and expanding an object-like macro reads its body straight from the file's table.

What a translation unit owns is small: the macro table, the include stack and the tokens it
produces. Locations are 32-bit: each file a translation unit reads gets a range, and text made by
`#` and `##` lives in a range of its own.

`__has_feature(x)`, `__has_cpp_attribute(x)` and their relatives are answered from
`pp_features.inc`, a table of clang's own answers that `tools/pp/gen_feature_tables.py` writes
by asking clang about every name the engine, MSVC and Windows SDK headers ask about. A name
that is not in the table is answered 0 and recorded, and the comparison below reports it.

### How it is checked

`tools/pp/compare_with_clang.py` runs `clang-cl -E` on each of the quick benchmark's 72
compiles (precompiled header off, so the forced includes are read as text), lexes clang's
output back into tokens, and requires our tokens to be the same ones in the same order.

| Compiles | Tokens after preprocessing | Different |
|---|---|---|
| The 72 quick-benchmark compiles | 207.2 million | 0 |

`tests/pp` holds the unit tests that run everywhere, with no clang and no disk: `cases.txt` is
38 small translation units, `tools/pp/gen_unit_cases.py` asks clang for the tokens of each, and
the test requires the same from us, with the files held in memory. Hand-written tests cover
diagnostics, locations and what a session keeps.

### Speed

CPU time to preprocess the 72 compiles, on the development laptop:

| | CPU time | How |
|---|---|---|
| `clang-cl -E` | 254 s | 72 processes, each reading every header again |
| Ours | 6 to 15 s | one thread, one session, 4,264 files read once |

Our time is for producing the tokens, not for writing them out, and it varied that much from
run to run with what else the machine was doing. Each compile produces about 3 million tokens,
most of them from the headers the precompiled header would hold; a session that has already
seen the headers still expands them again for every compile. This is a first measurement of an
implementation nobody has profiled yet.

The predefined macros (`_MSC_VER`, `__clang__`, the command line's `/D` flags: 486 in all) are
still taken from clang (`-dM`) by the comparison script. Building that list ourselves comes with
our own command-line handling.

### Known differences from clang

None of these occurred in the 72 compiles.

- **`/##/`**: pasting two slashes makes a comment in Microsoft mode, which swallows the rest
  of the line. We leave the two tokens.
- **`__TIMESTAMP__`** is a fixed string, not the file's modification time.
- **`#line` history.** Only the most recent `#line` of a file is kept, so a location before it
  reports the line the latest one implies. Nothing asks about such a location yet.
- **`__is_identifier(x)`** and the other feature questions for a name outside the generated
  table answer 0.
- **Messages.** The wording of errors is ours, `#warning` is not reported, and warnings clang
  gives (macro redefinition, extra tokens after a directive) are not produced.
- **Modules and `#embed`** are not implemented.

## Next: the parser

Declarations and expressions to a syntax tree, then names, types and templates. The check moves
from tokens to what a compile must agree on: record layouts, mangled names and diagnostics, and
finally the object file.
