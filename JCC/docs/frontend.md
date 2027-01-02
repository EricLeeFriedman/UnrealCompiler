# The frontend

Our own C++ frontend. Every stage now exists, from the lexer to LLVM IR, and it compiles whole
Unreal Engine 5.8 builds: an editor built this way passes the engine's automation tests as one
built by clang-cl does, and it ships as `Compiler=Jcc` ([use-compiler-jcc.md](use-compiler-jcc.md)).
A file it cannot compile yet goes to LLVM's clang-cl, so a build always completes. Each stage was
built and checked on its own, against clang, on the files the benchmark compiles; the sections
below say how. [full-build.md](full-build.md) covers the whole build.

| Stage | State | Checked against |
|---|---|---|
| Lexer: text to tokens | done | clang's raw token dump, token for token |
| Preprocessor: includes, macros, conditionals | done | `clang -E`, token for token |
| Parser: declarations and scopes | done | clang's list of declarations (`-ast-list`), name for name |
| Parser: statements and expressions | done | clang's tree (`-ast-dump`), function body for function body |
| Semantic analysis: types, constants, record layout | done | clang's record layouts (`-fdump-record-layouts-complete`), line for line |
| Semantic analysis: class templates | done where a layout or a constant asks for an instantiation | the same dump: the layouts of the specializations |
| Semantic analysis: the types of expressions | done, in lambdas' bodies too, and in a template for what does not depend on its parameters | clang's tree (`-ast-dump`): the type and value category of each expression |
| Semantic analysis: overload resolution | done, with template arguments deduced for calls of function templates | the same dump |
| Semantic analysis: the bodies of template instances | done for the functions calls and operators resolve to | clang's dump of the bodies it instantiated |
| Semantic analysis: constructors | done for the variables a function declares and the objects `T(a)` and `new T(a)` make | the constructor clang's dump names for each |
| Semantic analysis: conversions, destructors, closure types, constexpr | done as far as the build needs them | the same dump, and running the code (below) |
| Code generation: LLVM IR | done: whole UE editor builds, with CodeView debug info | running each module against clang's own compile of the same source; the objects' symbols against clang-cl's ([full-build.md](full-build.md)); the editor's automation tests |

The target dialect is the one Unreal's clang-cl command lines select: C++20 with Microsoft
extensions and compatibility (`/std:c++20`, `-fms-compatibility-version=19.50`).

## The lexer (`src/lex`)

`lex_file(&tokens, text)` turns one file's text into an array of `Token`s, ending with an `Eof`.
It covers translation phases 1 to 3: backslash-newline splicing, comments, and the split into
preprocessing tokens. It does not run directives, expand macros or know keywords; that is the
preprocessor's job, and it works from these tokens.

A `Token` is 12 bytes: the byte offset and length of its span in the file, a kind, and flags.
It holds no pointer and no copy of its text, so a header's token array depends only on the
header's bytes. That is what lets a process lex each header once and share the result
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

1. **Unit tests** (`tests/lex/test_lexer.cpp`, the `lex.unit` test) state the tokens and flags for
   small inputs covering each rule above, and lex random text to check that tokens stay in
   order and inside the file. Under ASan that run also shows the lexer never reads past the
   terminating zero.
2. **Comparison with clang** (`tools/lex/compare_with_clang.py`). clang lexes each file in raw mode
   (`clang -cc1 -dump-raw-tokens`), our `jcc-lex` tool lexes the same file, and the script
   compares every token's kind, offset, length, start-of-line flag and backslash-newline flag.
   It needs clang 20 and the engine, so it runs on the benchmark machine and not in CI.

```bat
python tools\lex\compare_with_clang.py --jcc-lex build\tests\lex\Release\jcc-lex.exe --quick-cache bench-results\quick-cache\jcc
python tools\lex\compare_with_clang.py --jcc-lex build\tests\lex\Release\jcc-lex.exe --tree engine\Engine\Source\Runtime --bench 5
```

Results on the i9-12900HK laptop, clang 20.1.8, 2026-12-02:

| Files | Count | Tokens | Files that differ |
|---|---|---|---|
| Everything the 72 quick-benchmark compiles read (engine, MSVC and Windows SDK headers) | 4,273 | 6.1 million | 0 |
| All of `Engine/Source/Runtime` and `Engine/Source/ThirdParty` | 83,880 | 151.6 million | 0 of the 83,878 clang accepts |

Two third-party files in the second set are UTF-16, which clang refuses to read; see below.

### Speed

`jcc-lex <list> --bench <n>` reads the files into memory, lexes them all `n` times on one thread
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
- **`\N{NAME}`** in strings and character literals is known for Latin, Greek, Cyrillic, punctuation, symbols and the like
  (`char_names.cpp`). A function that uses any other name is not generated.
- **A block comment closed by `*`, backslash-newline, `/`.** clang accepts it with a warning. We
  do not see that as the end of the comment.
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
by asking clang about every name the engine, MSVC and Windows SDK headers ask about, and about
every warning there is. A name that is not in the table is answered 0 and recorded, and the comparison below reports it.

### Precompiled headers

Every compile of a module starts with the same predefines and forced includes (the shared PCH
header and the module's `Definitions.h`): about 3.9 million of PhysScene's tokens, and most of
the time spent preprocessing and parsing. Our precompiled header is an image of the
preprocessor's and the parser's memory once they have read that prefix
(`src/parse/pch.h`):

- Every arena they use is made between `arena_place_begin` and `arena_place_end`, which reserve
  each one at a fixed address, in the order they are made. The structs themselves (`PpSession`,
  `Pp`, `Parser`, the keyword table) live in the first of them.
- `jcc-frontend --pch-out FILE` preprocesses the prefix alone (`PpOptions.prefix_only`), parses it,
  and writes the bytes of those arenas.
- `jcc-frontend --pch FILE` makes the same arenas in the same order, so they land at the same
  addresses, and maps the file's bytes there, copy-on-write (`os_map_file_at`): every pointer
  in them is right as it is, and only the pages a compile touches are read. `pp_enter_main`
  then takes the job's own options (whose text is in another arena): its search directories,
  with an empty cache of what was found in them, its main file and, before that, any forced
  includes the image did not read. The parser takes the new tokens (`parser_append`).

Nothing is serialised, so there is no format to keep in step with the data structures. The
price is that the image is only good for the program that wrote it, loaded at the same address
(jcc-frontend is linked with `/DYNAMICBASE:NO`, or `-no-pie`, for that, since some pointers are to string
literals), and for the same options but the main file. The header records both, and a file
that does not match is ignored with a message, and the headers are read as before. Semantic
analysis is not in the image yet: it starts from the parsed declarations each time.

**Shared images.** UBT gives most modules a shared PCH (`SharedPCH.UnrealEd.Cpp20.h` serves
about 15,900 of the editor build's 23,080 compiles), and each compile forces it, then its own
module's `Definitions.h`. With `--pch-out FILE --prefix-includes 1`, the image is the predefines
and the first forced include only, and its key is what MSVC's `/Yu` checks: the working
directory, the predefines, the date and time, the packing and that header, but not the search
directories (`pch_key`). Any compile that starts with the same header then reads it, whatever its
module: `pp_enter_main` reads its other forced includes after the image, with its own include
directories, as if they still came first. The prefix's headers were found through the include
directories of the job that made the image, as MSVC's are through the PCH compile's. The editor
build has 29 keys; the 23 with 8 or more compiles cover 23,058 of the 23,080
(`tools/bench/full_build.py plan --pch` makes one image action per such key).

On 314 compiles sampled across those 23 keys, each read from the image of another module's job,
every module came out byte for byte the same as without it, and preprocessing and parsing went
from 247 s to 22 s of CPU (sema the same, 84 s). On the 179 unity files of the unity gate, all
179 modules are the same, and preprocessing and parsing went from 163 s to 39 s.

On the 72-file benchmark (8 processes at once, `--ir`), the 72 modules come out byte for byte
the same with and without it, and:

| | Wall | CPU | Preprocess and parse (CPU) |
|---|---|---|---|
| Without | 15.0 s | 111.5 s | 55.4 s (preprocessing 31.5 s) |
| Building the 9 images | 1.8 s | 8.3 s | |
| With, reading the image | 10.4 s | 79.2 s | 12.0 s (preprocessing 10.6 s) |
| With, mapping the image | 7.9 s | 60.3 s | 3.6 s (preprocessing 1.3 s) |

An image is about 240 MB (2.2 GB for the 9). Reading all of it back was most of the 10.6 s;
mapping it, a compile reads only what it touches. `sema.pch` checks it end to end on a small
prefix (`tests/sema/pch_test`); where a sanitizer keeps its own memory at the image's
addresses (ThreadSanitizer), there is no image and the test is skipped.

Sema in the image as well would save less than it seems: running each compile's sema and
generation a second time, with every answer already worked out, takes 27.7 s of the 51.6 s, so
at most 24 s could be saved, and only the prefix's part of that. Semantic analysis also
assumes the whole translation unit is parsed (each main file completes classes and adds
definitions the prefix only declares), so answers worked out for the prefix alone could be
wrong for the compile. Debug information is the larger cost: 33 s of the 51.6 s.

**Declarations gone over once.** A module's generator goes over every declaration, three times (the
variables, the functions, the exported classes), to find those the module has whether used or not.
For the largest shared PCH that is 395,000 declarations, about 0.25 s in each compile, however
small. So the program that makes an image first goes over the prefix itself (`ir_look_over_prefix`,
ir/ir.h) and lists, in the parser's arena, the declarations that gave the module anything (6,400
of them); a compile goes over the listed ones and its own. Three kinds of the prefix's declarations
are gone over although they gave nothing when the image was made:

- what the prefix does not settle: specializations, members defined for one instance, variables of a
  type that is not known yet. These are listed.
- a declaration whose name the compile declares again in the same scope: `extern void F();` after
  an inline `F` makes every module define it.
- a class of the prefix with a member the compile defines: with its constructor, the module of
  an exported class may have a constructor closure.

`sema.pch` has one of each.

Sema's own passes that gather something from the whole translation unit (members defined outside
their class, specializations, explicit instantiations, exported classes) share one more such list,
`noted_decls` (sema_internal.h), found in one pass over the declarations, or taken from the image.
So no pass goes over every declaration (or, for the lambdas of `decltype`s, every `decltype`)
again for each specialization of a member template or each lambda named.

The image has three more such lists, for what sema looks for in the whole translation unit: the
using-directives, the lambdas (each with the tokens its body is between), and which of the words
`sema_writes_gnu_attribute` is asked about are written in an `__attribute__`.

With debug information too, if the prefix's own object describes its types (below). If not, the
generator still goes over all of the prefix, as what that makes is described.

With `--pch-obj` (and `--ir`) on both steps, the prefix's exported functions are defined once,
as clang-cl does in a /Yc PCH's object: `--pch-out FILE` also writes `FILE.ll`, the module of
the prefix alone with only those (functions declared `dllexport` or members of a `dllexport`
class, their exported special members, and the members of the template instances such a class
derives from), and each module made with `--pch` declares them instead of defining them
(`IrOptions::prefix_decls`, `pch_object`). That object has to be linked with the modules. What
it exports is the same as what clang-cl's PCH objects export for all four (Core, CoreUObject,
Engine and UnrealEd), counting the virtual tables of exported classes and of the instances they
derive from, and the static locals of exported functions, which are exported as MSVC does. On
all 72 compiles, every symbol a module defined without the PCH is defined by it or by its PCH's
object, and it needs nothing new from elsewhere.

`--pch-obj` does the same for debug information, which was most of the time left. The PCH's
object describes every class the prefix defines, whether it is used or not, and keeps them
all (the compile unit's `retainedTypes`). It also describes in full the template instances
those classes name, made or not, but only declares the instances that only such an unmade
instance names: those can go on without end (Eigen's `Transpose<Transpose<...>>`, which ran
ResonanceAudio's PCH out of memory), and a module that makes one describes it itself. A module built from the PCH declares those classes
(`DIFlagFwdDecl`, with their unique names), so the debugger finds them in the PCH's object, as
it does for any class declared in one object and defined in another. The module still
describes, in full, its own classes, the instances it makes, and the classes the prefix
declares and it defines. On the 72 compiles, 8 processes at a time:

| | Frontend CPU | Backend CPU (`-O2`) | `.ll` | `.obj` |
|---|---|---|---|---|
| No PCH | 110.8 s | 202 s | 2,016 MB | 729 MB |
| PCH, classes in each compile | 60.3 s + 8.3 s to build | about the same | about the same | about the same |
| PCH, classes in the PCH's object | 29.3 s + 20.8 s to build | 93 s + 41 s for the 9 objects | 380 + 639 MB | 114 + 252 MB |

Sema's share of the frontend goes from 52 s to 24 s, because the members of the prefix's
classes are no longer worked out for every compile. One gap: 48 classes, in 5 of the 72
compiles, are described in full without the PCH and in neither object with it. Each is reached
only through a prefix class, and is either an instance the PCH could not complete (`TArray` of
a class only declared there) or a class the prefix names in a way that is not a declaration of
it. The debugger shows those as declared unless another object describes them.

On the frontend route (`jcc.exe`, server/cc_compile.cpp), under
`Compiler=Jcc`, each compile's first forced include is a PCH whose object describes every class
the PCH defines: our own create (`/Yc`, `IrOptions::pch_object` on the whole translation unit,
[build-scheduler.md](build-scheduler.md#precompiled-headers-on-the-frontend-route)), or clang-cl's
with `-fpch-debuginfo` (`pch_debug_info`) where ours gave up.
So with `frontend_debug_info` and `pch_debug_info` both on, a compile whose first forced include
has its `.pch` beside it (how clang's driver finds a PCH for `-include`) starts from its image, or
parses that header apart, then the rest, and declares the classes it defines (`IrOptions::prefix_types`) as above:
not instances, and not classes in an unnamed namespace, whose unique names carry a hash of the
main file's name. Its exported functions are still defined in the module. `jcc-frontend
--pch-types` does the same. On 40 compile suite jobs (4 at a time, LLVM at -O2):

| | Frontend CPU | LLVM CPU | `.ll` | `.obj` | `.debug$T` |
|---|---|---|---|---|---|
| No debug information | 33.2 s | 23.3 s | 61 MB | 8.5 MB | |
| Every class described | 56.9 s | 123.6 s | 1,824 MB | 659 MB | 526 MB |
| The PCH's classes declared | 34.6 s | 37.5 s | 177 MB | 54 MB | 26 MB |

Outside the debug metadata the modules are the same on all 40. For one of them
(SToolPresetManager.cpp, SharedPCH.UnrealEd) the 316 classes it declares that it described
before are all complete in the PDB of a 5.8.4 editor build's SharedPCH.UnrealEd object, built by
clang-cl 20.1.8.
Types it no longer reaches at all are mostly instances that only declarations in the PCH name
(`TMap<...>::TIterator`, `std::conditional<...>`): clang-cl's own compiles with that PCH do not
describe them either.

### How it is checked

`tools/pp/compare_with_clang.py` runs `clang-cl -E` on each of the quick benchmark's 72
compiles (precompiled header off, so the forced includes are read as text), lexes clang's
output back into tokens, and requires our tokens to be the same ones in the same order.

| Compiles | Tokens after preprocessing | Different |
|---|---|---|
| The 72 quick-benchmark compiles | 207.2 million | 0 |

`tests/pp` holds the unit tests that run everywhere, with no clang and no disk: `cases.txt` is
40 small translation units, `tools/pp/gen_unit_cases.py` asks clang for the tokens of each, and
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
- **`__is_identifier(x)`** and the other feature questions for a name outside the generated
  table answer 0.
- **Messages.** The wording is ours, and of the preprocessor's warnings only `#warning` (`-W#warnings`), `-Wundef`,
  `-Wmacro-redefined`, `-Wextra-tokens` and `-Wcomment` are given ([Diagnostics](#diagnostics)).
- **Modules and `#embed`** are not implemented.

## The parser (`src/parse`)

`parse_translation_unit` reads a translation unit's tokens from the preprocessor and builds two
things.

**The tree of declarations**: namespaces, classes, enums, functions with their parameters and
locals, templates with their parameters, aliases, using-declarations. Every declaration is a
32-bit index into one array, with its kind, name, scope and parent. This much is needed before
anything else can be parsed at all: `a * b;` declares `b` if `a` is a type, and `x < y > z`
names a template only if `x` is one. So the parser keeps scopes and looks names up as it goes:
through enclosing scopes, base classes, using-directives, inline namespaces and the classes a
qualified name goes through.

**The syntax tree of what the declarations hold**: a function's body, a variable's initializer,
a default argument. Statements and expressions are `Node`s in one array, each with its kind, its
token, and its children as a list of 32-bit indices; a declaration's `init` is the root of its
tree. A node says what was written, not what it means: `a + b` is a `Binary` whether `+` is
built in or an overloaded operator, and a type inside an expression (`sizeof(T)`, a cast's
target) is kept as the range of tokens it was written with. The parser computes no types. Those
come with semantic analysis, which reads this tree.

- **Member function bodies wait.** Inside a class, function bodies, default arguments and
  default member initializers are skipped and parsed when the class is complete, as the
  language says, so they see members declared after them.
- **Template bodies wait too, before C++20.** They are read at the end of the file, as clang-cl does, and so find
  what is declared after them. `constexpr` functions, and those whose result is
  deduced from the body, are read where they stand. `/permissive-` and `/Zc:twoPhase` read every
  body where it stands; `/permissive` and `/Zc:twoPhase-` make the bodies wait in C++20 and later too. The last of these flags counts.
- **Looking ahead.** Where a statement could be a declaration or an expression, or a `(` could
  start a cast, the parser tries one reading without declaring anything and falls back to the
  other.
- **Guesses are counted.** Some questions need types the parser does not have: is
  `p.get<int>(1)` a call of a member template when `p`'s type depends on a template parameter?
  The parser answers from what it knows (is any template named `get`?) and counts the answer in
  `ParseStats`, so the places semantic analysis has to settle are known. Over the 72 compiles
  it guessed 14,384 member templates and 7,454 templates, and no type.
- **Nothing is built while looking ahead.** Nodes are made only on the reading that is kept.

### How it is checked

`clang-cl -fsyntax-only -Xclang -ast-list` prints the qualified name of every declaration clang
made, in order. `tools/parse/compare_with_clang.py` runs it on each of the quick benchmark's 72
compiles, runs `jcc-parse` on the same compile, and compares the two lists line by line.

| Compiles | Tokens | Declarations | Syntax errors | Compiles whose lists differ |
|---|---|---|---|---|
| The 72 quick-benchmark compiles | 205.5 million | 18.76 million | 0 | 0 |

clang's list also shows what its semantic analysis did, which the source does not say and this
parser does not do. The comparison accepts these and counts them:

| Accepted difference | Lines |
|---|---|
| Variable templates and static members of class templates that clang instantiated: clang lists them again | 1,830,316 |
| Fields that clang lists after a class's other members once the class has been used in certain ways | 43,394 |
| A template's or requires-expression's parameters printed with or without their class, depending on whether clang made deduction guides or checked the constraint | 20,537 |
| `using Base::Base;` named by the type as clang's type checking spells it | 1,067 |
| `friend int f<>(...)`: clang lists the specialization it instantiated | 246 |
| Unnamed parameters of a lambda in a default argument, listed again where the function is declared again | 2 |

The syntax tree is checked against clang's own. `clang-cl -fsyntax-only -Xclang -ast-dump`
prints clang's tree; a compile that uses a precompiled header prints only the code that is not
in it. `tools/parse/compare_bodies.py` reduces every function body there that was written (not
instantiated) to one line, the statements, operators and literals in the order they are written,
and `jcc-parse --bodies` writes the same line from our tree.

| Compiles | Function bodies compared | Bodies that differ | Bodies only one side has |
|---|---|---|---|
| The 72 quick-benchmark compiles, outside their precompiled headers | 83,338 | 0 | 0 |
| The compile that makes Core's precompiled header, up to where clang's dumper crashes | 8,229 | 0 | 0 |

What a line leaves out, because clang's tree has it only after type checking or in another
shape: names, calls, member access, subscripts, parentheses, constructor initializers and the
inside of types. 273 more bodies were not compared because clang's tree has their operands in
another order than they are written (`a != b` rewritten to use `operator==`, the atomic
builtins). Most of the code is inside the precompiled headers, and clang 20's dumper crashes at
the same point in all seven compiles that make them (`--pch`), so the 8,229 are the standard library, the
intrinsics headers and the start of Core; the rest of the engine's headers is covered where the
72 compiles include headers their precompiled header does not.

`tests/parse` holds the unit tests that run everywhere: `cases.txt` is 30 small translation
units, `tools/parse/gen_unit_cases.py` asks clang for the declarations and the function bodies
of each, and the test requires the same from us. Hand-written tests cover syntax errors, the
type-or-value decisions, the guesses and the deferred bodies.

### Speed

CPU time for the 72 compiles, on the development laptop:

| | CPU time | What it covers |
|---|---|---|
| `clang-cl -fsyntax-only` | 259 s | 72 processes: preprocessing, parsing and all of semantic analysis |
| Ours | 19 to 21 s | one thread: preprocessing (6 s) and this parser (13 to 14 s) |

The two rows do not do the same work: clang's includes semantic analysis and template
instantiation, which is most of a frontend's time and which we have not written. The comparison
only says the part that exists is not slow. Nothing here has been profiled yet.

Building the syntax tree did not change the parser's time measurably: the same build with node
creation switched off parsed the 72 compiles in the same time, within the run-to-run noise.

### Known differences from clang

- **No types.** Overloads are not told apart, nothing is instantiated, and no semantic error
  is reported: the parser accepts programs clang rejects.
- **Not in the tree yet**: the inside of an MSVC `__asm { }` block, and expressions inside a
  type (an array bound in a cast's type, a template argument). They are parsed and checked for
  syntax, but no nodes are kept.
- **`__if_exists` and `__if_not_exists`** outside a function are read as declarations of the scope
  around them when their condition holds. A group whose condition depends on a template parameter,
  or asks about a name that begins with an underscore and is not found, is stepped over. In a
  function's body the condition is asked in each of a template's instances, and a group for which it does not hold is nothing.
- **Guesses** (above) are right on everything in the 72 compiles, but they are guesses.
- **Which arguments depend on a template parameter** is not followed. Two rules about how
  clang names a declaration ask for it (an inherited constructor's using-declaration, a friend
  function named through a class template) and use an approximation.
- **`class X` in a default argument or a default member initializer** declares `X` at a
  different place in the list than clang does. It did not occur in the 72 compiles.
- **Messages.** The wording of errors is ours.
- **Modules** are not implemented.

## Semantic analysis (`src/sema`)

`sema_begin` starts on a parsed translation unit; `sema_decl_type` gives a declaration its type
and `sema_layout` a class its layout. Both work on demand and remember what they worked out, so a
class is laid out once, when something first needs it, and a template is instantiated only where
something needs the instantiation.

### Types

A type is a 32-bit `QualType`: the index of a `Type` in one table, shifted left by three, with
const, volatile and restrict in the low bits. Each type is made once (the table is hashed), and
each knows its canonical form, the same type without typedefs, so two types are the same type
when their canonical forms are equal. Kinds: built-in, pointer, the two references, member
pointer, array, function, record, enum, typedef, GNU vector, and these:

- **Written** is sugar for a type named in the source, holding the tokens that name it. clang
  prints a field's type the way it was written ("N::Int", "struct X"), so we do too.
- **Unresolved** stands for a type this stage cannot know, with the reason: decltype, auto, a
  constant it cannot evaluate, a name nothing declares. Anything built from it says so too.
- **Param**, **DependentArray** and **PackExpansion** are what a template parameter, `T[N]` and
  `Ts...` are while the parameter has no argument. They exist so that a partial
  specialization's arguments can be written down and matched; nothing with one in it is ever
  laid out.

### Reading types from the tokens

The parser does not build types, but it records what reading them back needs (`DeclSyntax` in
parse.h): where each declaration's decl-specifiers and declarator are, the declaration lookup
found for every name it looked up (`Parser::tok_ref`, one per token), where each template
argument list and class or enum specifier ends, the syntax tree of every array bound, bit-field
width, enumerator value, `alignas` operand and template argument that is an expression, and how
`#pragma pack` changed along the token stream. `sema_resolve.cpp` is then a small parser over a
declaration's tokens. It reads everything a declarator can say: pointers, references and member
pointers with their qualifiers, arrays, function types with their parameters, qualifiers,
noexcept and trailing return types, declarators in parentheses, and attributes anywhere.

A name's meaning is what the parser found at that token, with one exception: a name that the
parser found inside a class template (or did not find, because a base class depended on a
template parameter) is looked up again in the specialization being read, through its bases as
they are there.

### Templates

Nothing is copied to instantiate a template. An `Inst` is a template with one list of
arguments, made once for each list, and a declaration inside a template is then known by the
pair (declaration, instance): its type is its tokens read again with the parameters standing for
that instance's arguments, and what sema works out for it (type, value, layout) is kept under
the pair. `Env`, which every reading function takes, is the instance and the declaration whose
tokens are being read.

- **Parameters are found by position.** A template declared twice has two sets of parameter
  declarations, so a parameter is its depth (how many templates are around its own) and its
  index, and an instance holds the arguments of its definition's parameters in order.
- **Arguments** are types, values, templates and packs (`TArg`). Matching the written
  arguments to the parameters gathers packs, fills in default arguments (read with the
  arguments before them) and converts a value to its parameter's type. Arguments are canonical,
  so `A<Int>` and `A<int>` are one instance.
- **A specialization gets its definition when something needs it** (`inst_complete`): a field
  of that type, a base, `sizeof`, a member looked up in it. The explicit specializations are
  compared with the arguments; then the partial specializations are matched by deduction (their
  own arguments, written with `Param` types, against the instance's), what was deduced is put
  back into the specialization's arguments and must give the instance's, which also decides
  `enable_if`-style conditions, and among those that fit the most specialized wins. Otherwise
  the template's own definition is used. A pointer to `A<int>` names the instance and never
  instantiates it, as in clang.
- **Substitution failure is an answer, not an error.** `typename T::type` with `T = int`, or a
  member that does not exist, gives `Why::Substitution`, and a partial specialization whose
  arguments fail that way just does not match. A type or constant this stage cannot work out
  is something else: the specialization then cannot be chosen, and says why.
- **Alias templates** stand for their type, read with the arguments. **Variable templates**
  have values, with partial specializations chosen the same way. **Pack expansions** in
  argument lists, base lists and function types are read once for each element; fold
  expressions and `sizeof...` are evaluated. `__make_integer_seq` and `__type_pack_element`
  are built in, as in clang.

### Constants

`sema_const.cpp` evaluates constant expressions on the parser's syntax tree, with the
usual arithmetic conversions of x64 Windows (int and long are 32 bits): literals with their
suffixes, enumerators (an enum without a fixed type is int, as Microsoft's are; one in a template
has the size and sign its values need, as clang gives it), const and
constexpr variables, `sizeof` and `alignof`, casts, and every arithmetic, bitwise, logical and
conditional operator. Names are read in an instance: a template parameter is its argument, and
`A<T>::Value` is looked up in the specialization that `A<T>` is there.

A call of a constexpr function is evaluated by running its body, that of the overload the
arguments' types choose. The body may be made of returns, ifs, `for`, `while` and `do` loops with
`break` and `continue`, and local variables of integer type that are assigned to (`=`, `+=`
and its kind, `++`, `--`). A local array of integers is made from its braces, `{a, b}` or
`{sizeof(Ts)...}` with one element for each of the pack's, and is read and written by index;
it decays to a pointer into it, which may be passed to another constexpr function and indexed
there. That is what `TVariant` needs: its storage is as large as the largest of its types,
found by a loop over an array of their sizes. A loop stops after a million steps. Objects
of class type, references that are written through and pointers to them are followed too.
So are destructors (a temporary's at the end of its full expression, a variable's at the end of
its block), and `new` and `delete` with the global allocation functions. An evaluation that leaves
something allocated, frees it twice or uses it afterwards gives no constant.

A partial specialization with a requires-clause (`template <...> requires(A != -1) struct
X<..., A>`, as `TStaticArray` has) is chosen or not by evaluating the clause with what was
deduced. A constexpr call of a function template deduces the template's other parameters from
the arguments' types, as far as a value says what type it has, so that a template its
constraint takes away is not a candidate (`FMath::Max<uint64>(16, alignof(T))` has a
`Max(T, U)` beside `Max(T, T)`, for T and U that differ).

`sizeof(f(T()))` in a constant is the size of what the chosen `f` returns: the functions of that
name are resolved for arguments that are each a `T(...)`. `TIsEnumClass` asks whether an enum
converts to `int` that way.

An expression in a requires-expression that is not `T::member` is judged by the expression
typer (`requirement_expr`, with `expr_valid`, as Unreal's own concepts are): typed with the
concept's arguments, where the requires-expression's parameters are its names, and for
`{ e } -> C` the type constraint is asked of `decltype((e))`. Unreal's generic `operator==`
is declared for two types of which one has a `UEOpEquals` member taking the other
(`requires(L& Lhs, R& Rhs) { { Lhs.UEOpEquals(Rhs) } -> CSameAs<bool>; }`), and is a candidate
of every comparison; it is now ruled in or out for most: the comparisons it leaves undecided
on the 72 compiles fall from 2,326 to 544.

A requires-expression is evaluated requirement by requirement, as far as each can be judged
(`E::name` for an enum holds only if the enum has that enumerator):
`typename T::X;` holds if the type can be named; `requires C;` if the constant is true;
`T::member;` if the class has the member, and `{ T::member } -> Concept<A>;` if it does and
`Concept<decltype((T::member)), A>` holds. An expression of any other shape is not judged: the
whole is then true only if nothing else is, false if another requirement is known not to hold,
and otherwise not known. A concept is its constraint-expression with the arguments in place.
This is what `TOptional` needs to choose its layout: whether its type declares
`bHasIntrusiveUnsetOptionalState`.

**Unreal's own concepts** are older than requires-expressions and ask the same question another
way. A concept is a class with a member template `Requires` whose return type is
`decltype(expressions)`, and `TModels_V<Concept, Args...>` is true if `Requires<Args...>` can be
named: it is the size of what overload resolution on `&Concept::template Requires<Args...>`
picks. That variable template (by its name, at namespace scope) is answered directly
(`requires_member_models`): the parser keeps the expression a `decltype` is written with
(`Parser::decltypes`), and the expression typer types it in an instance of `Requires` with the
arguments, as it types a template's body. `expr_valid` says whether it is well-formed, as far
as that is certain: yes if every part has a type; no if something certainly does not exist (a
call no candidate can take, a member or a `T::name` the class does not have, an operator with
neither a function nor a built-in meaning, a function chosen that is deleted, a value that does
not convert to what it is assigned to, a placeholder parameter whose type cannot be formed);
and otherwise not known, which fails as any constant that is not known does. Only the kinds of
expression whose every rule is followed are judged: names, literals, calls by name, operators,
assignment to something that is not a class, and a cast to the operand's own type. Functions
the operands name are not wanted as bodies: nothing is evaluated. A concept asked about while
it is being worked out fails whatever asks: a variable is not a constant inside its own
initializer, so the template whose `enable_if` asks does not substitute, and the question is
answered without it. (The adapter `operator<<(FArchive&, T&)` is declared for a `T` that
`FArchive` cannot already take, which asks whether `Ar << Value` is valid while that is being
decided.) An operator's answer is remembered for its operands' types, but not one worked out
while a candidate was left out this way: outside the concept's question the candidate is
there. Unreal's two adapters, `operator<<(FArchive&, T&)` and
`operator<<(FStructuredArchiveSlot, T&)`, each ask whether the other kind of archive takes
`T`, and `Slot << Field` is the second adapter only once the question inside it has found
nothing else. For that nothing else to be certain, a class argument to a parameter that is a
reference to another class, not const, is judged: it fits only through a conversion function
of the argument's class to an lvalue (`conversion_functions`), and a class with none does not
fit. Concepts more than 8 deep are not known.

The compiler's type traits (`sema_traits.cpp`): the ones that ask what kind of type something
is are answered from the type; `__is_base_of`, `__is_empty`, `__is_polymorphic`, `__is_final`
from the class; the trivial-and-POD family from the class's declared special members, following
clang's `CXXRecordDecl`; convertibility and constructibility only where no user-defined
conversion or constructor could be involved. A trait that is not known fails, and whatever
needed it is not laid out: a wrong answer would pick the wrong specialization.

### Record layout

`sema_layout.cpp` follows clang's `MicrosoftRecordLayoutBuilder`, which matches cl.exe: bases with
a vfptr are laid out first, the vfptr and vbptr are put in after the fields and push them back, a
class whose virtual functions all override a base's shares that base's vfptr, virtual bases come
last with a vtordisp in front where the class has a user-declared constructor or destructor and
overrides a virtual base's function (vtordisp mode 1, the default; in mode 2 every virtual base
with a vfptr gets one, and in mode 0 the class adds none: `#pragma vtordisp` sets the mode, and where no
pragma is in force `/vd0`, `/vd1` or `/vd2` does), an empty base adds no size, bit-fields share a unit only
with bit-fields of the same size, `#pragma pack` and /Zp cap field alignment, and
`__declspec(align)` and `alignas` set a required alignment that packing cannot lower, including
in the Microsoft position before the class-key (`MS_ALIGN(16) struct X`). An `alignas` whose
operand cannot be evaluated leaves the class without a layout: it is not taken for none.

A `[[msvc::no_unique_address]]` field of an empty class that has no fields takes no room: it
goes at offset 0 and the next field starts where it would have anyway. Two objects of one empty
class must still not share an offset, so, as clang does (`EmptySubobjectMap`), the layout keeps
the empty classes inside the fields placed so far by offset, and a field that would collide
moves: to the end of the data if the class has bases and this is the first try, otherwise on by
its alignment. Only fields are entered in that map, not bases, which is how cl.exe behaves. A
class whose only fields are such fields is itself empty, with a size that is not zero.

Which functions are virtual comes from the declarations: `virtual`, `override`, `final`, or a
function of the same name and signature in a base that is virtual. Signatures are compared by
canonical type; where a parameter's type is not known, the same spelling naming the same
declarations counts as the same type, and two different spellings leave the question open: that
class is not laid out rather than laid out wrong.

### The types of expressions

`sema_expr.cpp` gives an expression of a function body its type and its value category (lvalue,
xvalue or prvalue) from the parser's tree. It answers only where the answer does not depend on
choosing between overloads by the types of the arguments; anything else has no type, and neither
has what is built from it. So an answer that is given is meant to be right, and the count of
expressions without one says how much is left. What it does:

- **Literals.** An integer literal takes the first of the types its suffix and base allow that
  holds its value (`0x80000000` is `unsigned int`, `2147483648` is `long long`, `1i64` too); a
  string literal is an lvalue array of const characters whose bound counts code units, so escapes,
  raw strings, adjacent literals and UTF-8, UTF-16 and UTF-32 encoding are all followed. One that
  initializes an array of characters is instead a prvalue of the array's type, as clang has it.
  `__FUNCTION__`, `__func__` and `L__FUNCTION__` are arrays as long as the function's name:
  with its namespaces (but for inline ones) and classes for `__FUNCTION__`, as clang-cl spells it, alone for the
  other two (`tools/funcsig/funcsig.cpp` is the program its spellings were read from). In C++,
  `__FUNCDNAME__` is the function's mangled name, and `__FUNCSIG__` its signature as clang-cl
  spells it, "auto __cdecl N::f(void) [T = N::W]": a program that finds `__clang__` defined, as
  Qt, reads type names out of those words. Its text and its size can be used in a constant. A string literal with a
  suffix of the program's own (`"..."_SV`) is a call of a literal operator: the one declared
  with that suffix that unqualified lookup finds, chosen for the string's first character and
  its length, and the literal's type is what it returns. A number or a character with such a
  suffix is a call of its operator in the same way.
- **Names.** A variable, parameter, enumerator or function is what its declaration says; a
  reference names what it refers to; a named rvalue reference is an lvalue. A field named in a
  member function has the qualifiers of `*this` unless it is `mutable`. A qualified name is looked
  up again through the type its qualifier names, because the parser, without types, takes
  `TMathUtil<double>::MaxReal` for whichever declaration of that name it saw. `auto x = e`,
  `auto& x`, `auto* x` and `auto&& x` are deduced from `e`.
- **Member access.** `a.m` and `p->m` look `m` up in the class of the object and its bases,
  through anonymous structs and unions, in the instance of a template if it is one. A field has
  the object's qualifiers, and is an xvalue if the object is not an lvalue.
- **Built-in operators**, with the integral promotions (a bit-field by its width), the usual
  arithmetic conversions, pointer arithmetic, and the conditional operator's rules for two
  glvalues of one type.
- **`decltype(expression)`** written inside a function is a type the typer gives
  (`decltype_type`): a name or a member access alone is its declared type, a reference if it
  is declared one; any other expression is its type, as an lvalue reference if it is an lvalue
  and an rvalue reference if it is an xvalue. So `using X = decltype(f(a, b));` names what `f`
  returns for those arguments, and `X::g()` is looked up in it; in a template's instance, a
  typedef declared in the body is read with the instance's arguments. A function template's
  trailing return type, `auto operator+=(T&& s) -> decltype(Append(Forward<T>(s)))`, is typed
  with the instance's arguments once they are deduced, by a typer set up by hand (the usual
  one reads the function's type to begin, which this is); if the operand is ill-formed with
  them the type is a substitution failure, and the template does not take the call. Not
  outside functions.
- **A member of an unnamed struct or union** inside a class, named alone in a member function
  (`R` in `FColor`, `X` in a vector, each a member of a struct in a union), is looked up in the
  class: the parser finds no declaration for it.
- **Two vectors of one type** (GNU `vector_size`, which the SSE headers are written with) give
  that type under `+ - * / & | ^`, and `v[i]` is one of a vector's elements.
- **A member function of a class template that is specialized on its own**, outside the class
  (`template <> bool TVector2<float>::SafeNormalize(float) { ... }`), is typed in the instance of
  the class its qualified name says, not as a template's body.
- **Casts, `new`, `sizeof`, `this`** and the like, from the type that is written.
  `__builtin_offsetof` is a `size_t`.
- **Calls and overloaded operators**, by overload resolution (below). First the cheap answers
  that need no argument types: the only declaration of a name that takes that many arguments, or,
  of a const and a non-const member function with the same parameters, the one for the object;
  and a class that declares no `operator=` has the one that returns a reference to it.
  A call of an object of class type is its `operator()`: the only one that takes that many
  arguments, or the one overload resolution chooses for their types. `TFunctionRef<R(P...)>`
  declares `R operator()(P... params) const` with the class's own pack, which in an instance is
  a function of exactly that many parameters.
  A call through a pointer or a reference to a function (a variable, a member, a cast, another
  call's result) returns what the function type says; there is nothing to choose. An operator
  function called by its name, which the parser looks nothing up for, is looked up here:
  `operator==(o)` in a member function is the class's own if it has one, else the one
  unqualified lookup and the arguments' namespaces give; `x.operator()(1)` is the member; and
  `operator new`, `operator delete` and their array forms likewise, `::operator delete(p)` too.
  A member template called with arguments written, `x.Get<T>(a)`, takes them first, as a
  function template called by its name does. A class's `using Base::f;` makes the base's
  functions of that name candidates beside the class's own (`std::atomic`'s `load` and `store`
  are declared so); the first base that has the name is taken for the one written. That holds
  for a call on an object, `Ar.IsLoading()`, and for one by the name alone in a member
  function (`FArchive` takes most of its interface from a private base this way). A
  `using Base::m;` of something that is not a function is the base's member itself
  (`through_using`). A function called by its name alone that the parser found no declaration
  for is looked for in the class the calling function is a member of, a static member
  function's too: the parser does not look into a base that is a template's instance, which
  is where `FMath` has `Loge` from (`TUnrealPlatformMathSSE4Base<...>`). That holds in a
  function template's instance too (`FMath::Clamp<double>` calls `Max` and `Min`).
  A friend function written in a class template is a function of each instance of the class:
  where argument-dependent lookup finds it through one of the arguments' classes, it is a
  candidate in that class's instance (`Set::friend_classes`), which is how
  `Intersect(const TInterval<float>&, const TInterval<float>&)` is found.
  The compiler's atomic operations, `__atomic_fetch_add(p, v, order)` and its kind,
  `__atomic_exchange_n`, `__atomic_load_n`, `__atomic_store_n` and
  `__atomic_compare_exchange_n`, are typed by what the pointer points to
  (`atomic_builtin_call`).
  In a member function of a class written inside a class template, typed in an instance of
  the template (`TSizedHeapAllocator<32>::ForAnyElementType`, which every `TArray` has),
  `this` points to the class in that instance (`typer_begin_inst`): the class is not a
  template itself, and is named by its declaration and the instance it is in.
  A call by an unqualified name finds only the functions declared before it, as the language
  has it. In a template's instance, the arguments' namespaces are then looked in whole, since
  the instance is made after the template is written: `later(t)` in a template finds a
  `later` declared after it only through the namespace of `t`'s type.
- **Inside a template** that has no arguments, what does not depend on its parameters. There
  `decl_type` says only that a declaration is dependent, so `decl_type_written` reads the type
  of a variable, parameter, field or function all the same: it comes out whole if no parameter
  is in it (`int Count` in `TArray<T>`), and the expressions made of such declarations are typed
  as anywhere else. A call with an argument that has no type is left alone, since it is not
  decided until the template is instantiated. A name inherited from an instance of another
  template is looked up again in the bases, as for a qualified name.

- **Inside a lambda's body**, a local variable or parameter of the function around it is what
  the lambda's capture list makes it: captured by copy (by name, or by the default `=`), the
  name is the closure's copy, which is const unless the lambda is `mutable`; captured by
  reference, or not captured (a static local), it is the variable itself. An init-capture
  `[x = e]` has the type `auto x = e` would, const likewise, and `[&x = e]` is `e` itself; `e`
  is an expression of what is around the lambda. Lambdas inside lambdas apply their captures
  in turn. The lambda's own parameters and locals are ordinary ones.
- **A lambda itself** is an object of a type of its own (`TypeKind::Closure`: the lambda and
  the instance its body is typed in). Calling one returns the type written after `->`, or what
  its body returns first, as `auto` would have it, or nothing; that is worked out where the
  lambda is written, where its body's names mean what they do, and kept. A template deduces the
  type like any other, so `Run([&](int x) { ... })` has an instance, whose body calls the
  lambda. A lambda with an `auto` parameter is a template: its
  body is typed for each call's types. Whether a lambda
  converts to a pointer to function, or to a class through a constructor template (`TFunction`),
  is not judged.

Not typed: a call or an operator that a function template with a parameter pack could take,
unless the answer does not depend on it (below); in a template, whatever depends on a parameter,
and `this`, whose type is the template's own class.

### The bodies of template instances

A call or an operator that resolves to a function in an instance (a function template with its
arguments deduced, or a member of a class template's specialization) asks for that function's
body in that instance, if the body is in the translation unit (`Sema::body_insts`). The body is
then typed like any other, with the instance as its environment: the function's parameters and
locals, the fields of its class and `this` are read with the instance's arguments, and a
template's value parameter is the value it stands for. Typing one body asks for the bodies its
own calls resolve to, so the list grows until nothing new is asked for. One body is kept for
each list of arguments, though deduction makes a new instance at each call.

A call resolves to a declaration, and the body may be on another: a member of a class
template or a member template defined outside the class, or a function template declared
first and defined later. `function_definition` finds it: the function of that name in the same
scope that has a body and whose type, read in the instance, is the declaration's. Definitions
outside a class are not among the class's names, so they are gathered once by class and name
(`Sema::outside_defs`).

The branch of an `if constexpr` that an instance does not take is not typed, so the calls in
it ask for no bodies: `if constexpr (is_signed_v<T>) ... else ...` in an instance for `int`
makes nothing that only its `else` names. The condition is evaluated with the instance's
arguments; where it has no value here (inside a generic lambda, or a condition the evaluator
cannot follow) both branches are typed as before. clang's tree has an empty block where the
branch was, and `jcc-frontend --types` writes `Compound` there too, so the bodies still pair. A
lambda's return type, which is that of its first `return`, is likewise not taken from a
branch that is discarded, in an instance or not.

Expression types are remembered by node for a body as written, and by node and instance for an
instantiated one.

### Overload resolution

`sema_overload.cpp` chooses the function a call or an operator means from the types of the
arguments, as the language does:

- **The candidates.** For a call, the declarations of the name in the scope lookup found it in,
  and for an unqualified call those of that name in the namespaces of the arguments' types
  (argument-dependent lookup: a class's namespace, its bases', its template arguments', the class
  it is a member of; an enum's namespace). A function declared only as a friend is found only
  through its class. For an operator, the members of the left operand's class, the functions
  that are not members found from the function the expression is in (the nearest namespace
  around it that declares the operator, classes being passed over) and through the operands'
  namespaces, and the built-in operator. `a == b` is also tried as `b == a`, and `a != b` and
  `a < b` fall back on `operator==` and `operator<=>`, as C++20 has it.
- **The conversions.** Each argument's implicit conversion sequence to each parameter is ranked:
  exact, promotion, conversion, through a constructor or a conversion function, ellipsis. A
  reference binds or does not by the argument's value category and qualifiers. Within a rank
  the language's tie-breakers apply: an rvalue reference before an lvalue reference for an
  rvalue, the less qualified reference, no qualification conversion before one, the nearer
  base, anything before a pointer's conversion to `bool`, a base pointer before `void*`.
- **The choice.** The candidate that is no worse on every argument and better on one. Against
  the built-in operator, a function that takes the operands exactly wins, and so does one that
  needs no constructor or conversion function where the built-in operator would need a class
  operand converted.

- **Function templates.** `deduce_call` deduces a template's arguments from the call's: each
  parameter type of the function, written with the template's parameters, is matched against
  its argument's type by the matcher partial specializations use, with what a call allows
  beyond an exact match (a reference or pointer to a more qualified type, `T&&` taking an
  lvalue as a reference, `TFoo<T>` for an argument derived from a `TFoo`). Arguments written at
  the call (`Cast<T>(x)`) come first; a parameter nothing was deduced for takes its default
  argument. A function parameter pack at the end, `Args&&... args`, takes the arguments left:
  each is matched against the pack's pattern, and the template's packs get one element for
  each (none, if no argument is left). Then the template's constraints are evaluated with the arguments in place: a
  requires-clause that is a constant expression (the parser now keeps its tree; `UE_REQUIRES`
  expands to one), a concept that is one, and `enable_if`-style failures in a default argument,
  a value parameter's type or the function's type, which take the template out of the running.
  What is left is an instance in which the function's declaration is read like any other, and
  the function competes as a candidate; one that is not a template wins a tie against it.

- **Constructors.** `resolve_constructor` chooses among a class's constructors the same way,
  with the ones the class is given without declaring them: a default constructor if it
  declares none, a copy constructor unless it declares a copy or move constructor, a move
  constructor unless it declares either of those, a copy assignment operator or a destructor.
  `T x = a` leaves the explicit ones out. Where no constructor is called, none is named: an
  aggregate's braces, a value of the class that simply is the object (`T x = f();`), a
  conversion function's result. A class that inherits its base's constructors
  (`using Base::Base;`, `using Super::Super;`, `using TBase<T>::TBase;`) has them as candidates
  beside its own, all but the base's default, copy and move constructors. It may inherit from
  several bases, and a constructor of its own hides an inherited one with the same parameters.
  A class with a constructor taking `std::initializer_list` initialized with braces is left
  undecided.

A parameter nothing is deduced from, `TFoo<TIdentity<T>::Type>`, takes no part in deduction:
the other arguments say what `T` is, and the argument is then converted to the parameter's
type (`FString::Printf`'s format string is one: a class made from the literal, with the
arguments' types in it). A class made from an argument through a constructor template is
judged by deducing the template for that one argument.

What is not modelled is never guessed at. A conversion this cannot judge (a constructor
template whose arguments are not deduced, pointers that differ more than one level in), or a function template whose arguments
are not deduced here (a parameter pack that is not last, a requires-expression, a match
that fails by a rule not followed), makes a candidate a "maybe". Such a
template is only ruled out where that is certain: a parameter that does not depend on the
template's parameters cannot take the argument, or a parameter `TFoo<T>` meets an argument that
is neither a `TFoo` nor derived from one.

Of two function templates that take the arguments equally well, the more specialized wins: the
one whose parameter types the other's can be deduced from, and not the other way round
(`f(T, T)` before `f(T, U)`, `f(T*)` before `f(T)`). A template without a parameter pack is
before one that ends in a pack, and where each is deducible from the other, the one with more
qualifiers under its reference parameters is (`const volatile T&` before `const T&`). Of two
alike but for their constraints, the one whose constraints include the other's wins; a concept
before `auto` in a parameter is a constraint like any other. A template declared twice in one scope
(declared, then defined) is one candidate; two are taken for one template when they have as
many template and function parameters, each is deducible from the other, they return the same
type for this call and have the same constraints. A value parameter that defaults to `nullptr`
(`TEnableIf<...>::Type* = nullptr`) is deduced as the null pointer. With a maybe in play, the answer is given only if it does not
depend on it: a candidate that takes every argument exactly cannot be beaten; neither can one
that beats each maybe even if the maybe's unjudged conversions turn out as well as they can
(one through a constructor that may or may not exist is at best a user-defined conversion,
which any standard conversion beats); and if every candidate that could be chosen returns the
same type, that type is the answer whichever is.

Two things a declaration's type now takes from its initializer, since expressions need them: an
array declared without a bound gets it from its string literal or its braces, and a `constexpr`
variable is const.

### How it is checked

`clang-cl -fsyntax-only -Xclang -fdump-record-layouts-complete` prints the layout of every record
clang completed: each base and field with its offset (and bit range), the vfptr, vbptr and
vtordisps, size, alignment, and each field's type spelled out. `jcc-frontend` prints the same for
the records we lay out and names the others with the reason, and
`tools/sema/compare_layouts.py` compares the two on each of the quick benchmark's 72 compiles, a
record's text line by line. The forced includes are given to clang as `-Xclang -include`: with
`/FI`, the driver picks up the precompiled header next to the file by itself, and what is in it
is then not printed.

```bat
python tools\sema\compare_layouts.py --jcc-frontend build\tests\sema\Release\jcc-frontend.exe --quick-cache bench-results\quick-cache\clang
```

`jcc-frontend --trace <file>` writes, for each record that could not be laid out, the member or
base that stopped it and why, which is how the tables below were worked down.

Results on a Ryzen 9 5900X desktop (12 cores, 64 GB), clang 20.1.8, 2026-12-03:

| Records clang laid out, in the 72 compiles | Not specializations | Template specializations |
|---|---|---|
| All (lambdas' closure classes, 99,239, left out) | 373,231 | 2,991,256 |
| Laid out by us, identical to clang's | 335,498 | 473,088 |
| Laid out by us, the same but for how a field's type is spelled | 101 | 121 |
| Laid out by us, different layout | 0 | 0 |
| Named by us and not laid out | 37,632 | 153 |
| Not instantiated by us | 0 | 2,517,894 |
| Laid out by us and not by clang | 0 | 159 |

Before class templates, 207,638 of the first column were laid out: most of the 112,841 more
have a field or base that is a specialization.

Most of clang's specializations are missing from ours because of where each side
instantiates. clang instantiates a class template wherever a function body uses it, and, when it
instantiates a class, the declarations of all its members, which name more specializations.
Ours instantiates only what a record's layout or a constant needs, since function bodies are not
analysed yet. Seven helpers of type traits (`std::conditional`, `std::remove_reference`,
`std::remove_cv`, `std::decay`, `std::remove_extent` and Unreal's `TOr` and `TOrValue`) are
1.09 million of the missing ones.

Why records are not laid out, both columns together:

| Reason | Records | What it needs |
|---|---|---|
| A class inside a function template, which clang lays out once for each instantiation (35,000 of them are the empty struct a deprecation macro writes) | 37,205 | more function bodies instantiated |
| A concept or requires-expression whose expressions are not all judged (a constructor call, an assignment to a class, a call that is not resolved) | 255 | more of the expression typer's rules made certain |
| Other constants | 202 | |
| Others (a class that is only declared, decltype) | 123 | |

`TModels`, which `TSet` and `TMap` ask through `THasTypeLayout`, stopped 13,167 records before
it was evaluated; with it, 42,486 more records are laid out, all as clang has them.

Requires-expressions of the kind `TOptional` uses, which ask whether a type has a member or a
member type, are evaluated (below); that laid out 22,138 more records than before.

The 159 that only we lay out are records clang names another way: 120 are unnamed unions
written by a macro, which clang names by the line the macro is used on and we by the line in
the macro's definition, and 30 are `TDelegate<void (bool)>`, which clang prints with its default
second argument in one translation unit.

`tests/sema` holds the unit tests that run everywhere: `cases.txt` is 29 small translation units
covering each rule above (7 of them templates: instances, specializations, constants, packs,
members and bases, traits, constexpr calls), `tools/sema/gen_unit_cases.py` asks clang for their
layouts, and the test requires the same text from us. Hand-written tests cover the reasons a
record is not laid out, that a template is instantiated once and only on demand, and the trace.

### How the types of expressions are checked

`tools/sema/compare_types.py` gives each of the 72 compiles to `clang-cl -Xclang -ast-dump`, as
`tools/parse/compare_bodies.py` does, and reduces each written function body to the same line of
words; each word that stands for an expression (a literal, an operator, a cast, `sizeof`, `new`,
`this`) now carries the type and value category clang gave it. `jcc-frontend --types` writes the
same line from our analysis, the bodies are paired as before, and the types are compared word
for word. Names, calls and member accesses have no word of their own; they are checked through
the operators and casts they are operands of.

```bat
python tools\sema\compare_layouts.py --jcc-frontend build\tests\sema\Release\jcc-frontend.exe --quick-cache bench-results\quick-cache\clang
python tools\sema\compare_types.py --jcc-frontend build\tests\sema\Release\jcc-frontend.exe --quick-cache bench-results\quick-cache\clang
```

(The first leaves the job files the second reads.) clang's dump takes the typedefs off only the
outside of a type: for a `const TCHAR *` it prints that, not `const wchar_t *`. So where the two
spellings differ, the names clang kept are looked up among the typedefs our analysis found
(`jcc-frontend --types` lists them), and a name clang wrote without its namespace is taken for the
one we print with it. Those are counted apart, as "the same by names": a weaker check than the
same spelling, since a typedef inside a template is accepted for any type.

On the 72 compiles, 83,338 function bodies outside the precompiled headers, 283,813 expressions
that clang gives a type that does not depend on a template parameter:

| | Expressions | |
|---|---:|---:|
| The same type and value category, spelled the same | 254,596 | 89.7% |
| The same by names | 17,084 | 6.0% |
| Different | 0 | |
| Not typed by us | 12,133 | 4.3% |

What stopped the ones not typed, by the innermost operand that has no type:

| Why | Expressions | Needs |
|---|---:|---|
| In a template: `this` | 5,621 | a type for a template's own class |
| In a template: a cast or `new` of a type that depends on a parameter | 2,609 | a type for a template's parameters |
| In a template: a name, call or operator that depends on a parameter | 2,439 | instantiating the body |
| An operator that a template with a pack or a requires-expression could take, or with a conversion not judged | 1,357 | parameter packs, requires-expressions |
| A call the same way, or of a function that returns `auto` | 1,069 | the same, and the types of function bodies |
| A name the parser found no declaration for | 1,021 | name lookup with types |
| A lambda as an operand, or a call of one | 261 | closure types |
| Others (a variable or field whose type is not known) | 636 | |

Before overload resolution, 38,158 were not typed, 16,496 of them operators with a class or enum
operand; before template arguments were deduced, 20,331; before lambdas' bodies, 18,883.

In a template clang gives a bit-field's own type where an instantiation would promote it by its
width, and so do we there.

**The bodies of template instances** are compared the same way. clang's dump lists each body it
instantiated from a template of the translation unit itself (not of the precompiled header)
under the template; `jcc-frontend --types` writes ours after the other bodies. Two are the same
instance if they have the same name and words, the same function type, are members of the same
class template specialization (clang lists a specialization's arguments under it), and, for a
function template's, have the same template arguments (a lambda among them by where it is
written: every lambda is spelled alike).

| 7,581 instantiated bodies in clang's dump | |
|---|---:|
| Ours too | 2,764 |
| Expressions in those: the same as clang's | 14,928 of 15,102 |
| Different | 0 |
| Calls in those: the same function | 6,169 of 6,856 |
| Different | 0 |
| Variables and objects made in those: the same constructor | 1,453 of 1,467 |
| Different | 0 |

The rest of clang's are bodies we do not ask for yet: those reached through a conversion, a
destructor, a temporary's constructor or a call we did not resolve.

**Which constructor makes each object**: clang's dump has a `CXXConstructExpr` with the
constructor's type under a variable, a `T(a)` or a `new T(a)`, or none where no constructor is
called. `jcc-frontend --types` writes the same: after each `DeclStmt` the chosen constructor's
parameter types for each variable, or `-`; and a word of its own for an object an expression
makes, compared like the calls wherever a body has as many in both. `T(T(a))` makes one object,
by the inner expression.

| 31,944 variables declared and objects made by an expression, in the paired bodies | | |
|---|---:|---:|
| The same constructor, or none in both | 30,575 | 95.7% |
| Different | 0 | |
| Not resolved by us | 1,369 | 4.3% |

Not resolved are the ones with an argument that has no type, classes that inherit a base's
constructors or take `std::initializer_list`, and constructor templates not deduced.

**Which function a call means** is checked too, since the type a call returns says little about
it: every `GetTypeHash` returns `uint32`. clang's dump wraps each argument of a call in the
conversion to its parameter, so the type on the argument's own line is the parameter's type (what
a reference parameter refers to). `jcc-frontend --types` writes, for each call, those types from
the function we chose, and the two lists are compared call by call wherever a body has the same
number of calls in both (a call of a conversion function, which nothing in the source stands
for, is left out of clang's). Calls clang left unresolved in a template are not counted.

| 84,384 calls | | |
|---|---:|---:|
| The same function, by its parameters' types | 80,678 | 95.6% |
| Different | 0 | |
| Not resolved by us | 3,706 | 4.4% |

An overloaded operator is a call too, and is checked the same way: `jcc-frontend --types` writes
`$(a;b)` after the word of an operator expression that calls an operator function (its
parameters' types; a member's are the operands after its object), `$?why` if which function is
not decided, and nothing for a built-in operator; `compare_bodies.py` writes the same from
clang's `CXXOperatorCallExpr`. For `a = b` with a class that declares no `operator=`, the
operator the class is given: the one that copies, `$(const T)`, for an lvalue of the class or
of one derived from it, and the one that moves, `$(T)`, for anything else, unless the class
declares a copy constructor, a move constructor or a destructor and so has none. For a class
that declares its own, the one overload resolution chooses if it takes the value exactly and
is no template. Bodies with a comparison that C++20 rewrites (`a != b` through
`operator==`) are left out, as they are for types: clang lists their operands in another order.

| 14,773 overloaded operators, where either side names a function | | |
|---|---:|---:|
| The same function, by its parameters' types | 13,229 | 89.5% |
| Different | 0 | |
| Not decided by us | 1,544 | 10.5% |

Of the 1,544: 1,001 have an operand we give no type or find no operator function for, 350 are
assignments to a class that declares its own `operator=` where the choice is not certain, and
193 are ambiguous by the rules followed. Of one function template as written and with its
operands swapped, which C++20 tries for `==`, the one as written is chosen (`a == b` where
both sides are the template's own kind, as with Unreal's generic `operator==`).

(Calls of the compiler's built-in functions, `__debugbreak` and `__builtin_expect` under every
`check`, name no function and are not counted: 7,988 of them.) `compare_types.py` also counts
why each unresolved call or constructor was not resolved. The largest: an argument without a
type (1,404 calls and 5,724 constructors, mostly a lambda or a call of a template with a
parameter pack as the argument), a function template not deduced (1,961), a name the parser
found no declaration for (1,300), a conversion not judged (1,205), a member not found or an
object without a type (1,621).

Not resolved are the calls whose type was given without choosing (every candidate returns the
same), those with an argument that has no type, and those a template with a parameter pack could
take. The first run of this check found 24 calls that returned the right type from the wrong
function: a friend written in a class was taken for a member of it, and for visible to ordinary
lookup, which it is not; unqualified calls now look the name up themselves, from the function
the call is in.

`tests/sema/type_cases.txt` holds 46 small translation units for the unit tests (literals,
arithmetic, enums, pointers and arrays, value categories, members and `this`, member operators,
calls, casts and `new`, variables and `auto`, templates and lambdas, members defined outside
their class, overloaded operators, overloaded calls, function templates, lambdas, resolved
calls, instantiated bodies, constructors, qualified calls, parameter packs, closures, the order of templates, many arguments, calls that are not of a plain name, members brought in by `using`, functions declared after a call, parameters nothing is deduced from, `decltype`, inherited constructors, members of unnamed structs, member specializations: 1,066 expressions, 256 calls and each variable's constructor, 16 of the
bodies instantiated).
`tools/sema/gen_type_cases.py` runs clang and our analysis on each, requires that they agree,
and writes our lines into `sema_type_cases.inc`; the test then requires the same lines.

### Diagnostics

Sema reports an error only where the program is surely wrong. `sema_report(s, tok, severity,
code)` adds a `SemaDiag` (token, severity, `DiagCode`) to `Sema::diags`, once for each token and
code, at most 256 errors and 1,024 warnings. `sema_report_more` adds a second place for a note and a detail for the end of the text.
The list is empty, and costs nothing, unless something is reported. The text
of a code is our own wording (`sema_diag_text`); the conformance harness compares lines and
severity, not wording. Where sema cannot tell, it says nothing: a type that depends on a template
parameter is not reported, a template pattern that was never instantiated only for what is wrong whatever its
arguments are (a member defined outside that matches none declared, say; from C++20 on also, in its body, a member that a class
does not have, a call no function takes or an assignment that cannot be, where no template parameter has a part in it), and a name that
does not resolve is reported (as an undeclared identifier or an unknown type name) only when no
declaration anywhere in the translation unit has that name, so no scope, base class or namespace
could supply it. A translation unit that is or imports a C++20 module is not judged for such
names, since what a module exports is not read.
An error in what a macro writes is placed where the macro is used, as clang places it.

`jcc-frontend --check` types every expression of every body, as `--types` does, and prints sema's diagnostics after the
parser's as `error <file>(<line>): <text>` (or `warning`). They are counted in the `errors` figure
of its job line. The clang `-verify` conformance run uses it.

A compile through `jcc.exe` runs these checks after it has generated a file's code, on what is written in source
files. Function bodies in headers are not checked, except that errors are looked for in the instances of header templates that
the file's own code asks for. Of the declarations in headers, only the program's own are, and only
for what a declaration alone shows to be wrong; a `static_assert` in any header is evaluated. Of what comes from a
precompiled header's image, only such instances are looked at. `jcc-frontend --ir --check-sources` does the same.

A file with only warnings keeps its object, and `jcc.exe` writes the warnings to standard error itself (`sema/sema_messages.h`), in the
form clang-cl gives them, which Visual Studio, Rider, UBT and CMake read:

```
In file included from Unit.cpp:12:
Thing.h(3,9): warning: the variable 'Count' is never used [-Wunused-variable]
    3 |     int Count;
      |         ^~~~~
```

The words are ours. An unknown name that is one letter off a known one is told with that one ("'cuont' is not declared; did you mean
'count'?"). The name in brackets is clang's flag, so `-Wno-<name>` and `#pragma clang diagnostic ignored` work as they do
there. Notes say where a macro wrote the code, what a declaration hides, where a function was marked deprecated or deleted, or where a
private member is declared. An error in a template's instance or a generic lambda's body has a note for what asked for it, up to three
steps out. An error inside a system header that a line of the project leads to is told once, with the notes that lead to that line.
A call that no function takes lists up to four functions or constructors, each with why it was not taken: the number of
arguments, the argument that does not convert and the two types, or the part of a constraint that is false ("because 'sizeof(T) > 4' is
false"). An ambiguous call lists the functions it could mean. A variable is not called unused in a block that has an error, nor a
function in a file that has one: the error may be why.
`/FC`, `/diagnostics:`,
`-fdiagnostics-absolute-paths`, `-fno-caret-diagnostics`, `-fno-show-column`, `-fno-diagnostics-show-option` and
`-fcolor-diagnostics` change the form. `#warning` and `#pragma message` are told the same way.

An error stops the build, so clang-cl double-checks it. A file in which our frontend finds an error, or a warning that `-Werror`, `/WX`,
`-Werror=<name>` or `#pragma clang diagnostic error` makes one (`sema_warnings_as_errors`), is compiled by clang-cl, whose object or exit
code counts. `jcc.exe` then puts both compilers' messages together (`server/merge_messages.h`):

- An error or warning both have on one line is told in our words. Where ours has no note, clang's notes stay.
- What only clang-cl has is told as it wrote it.
- An error only we have is not told. `frontend.log` holds its place and text: "our frontend reported errors, and clang-cl none:
  Unit.cpp(12,5): error: ..." is a false error, and worth an issue. With "and clang-cl others" in place of "and clang-cl none" the
  file is wrong, and most often ours only follows from an error both have.

A file whose syntax is wrong is told what the preprocessor and the parser found; what its names and types have wrong is clang-cl's to say.
`JCC_CHECK=all` checks headers too, at a much higher cost, and
`JCC_CHECK=off` checks nothing ([speed-decisions.md](speed-decisions.md#checking-only-source-files)).

`jcc.exe` starts with those of the warnings below that clang has on without a flag. `jcc-frontend` starts with none. clang-cl style flags
turn them on and off: `-W<name>`, `-Wno-<name>`, and the groups `-Wall`, `-Wextra` (`-Wall`, unused parameters,
qualifiers that do nothing on a returned type, signed/unsigned comparisons and members left out of a list), `-Wunused` (unused variables, functions, labels, values, results, lambda captures, local typedefs and private fields; `-Wall` has these too) and `-Weverything`. `jcc.exe` also takes
clang-cl's levels: `/W1` to `/W3` are `-Wall`, `/W4` adds `-Wextra`, `/Wall` is `-Weverything`, and `/W0` and `/w` turn all off.
`/wd<number>` and `#pragma warning(disable : <number>)` turn off the four of MSVC's that clang knows: 4005 (`-Wmacro-redefined`), 4018
(`-Wsign-compare`), 4100 (`-Wunused-parameter`) and 4996 (`-Wdeprecated-declarations`). A header found in a system directory (`-isystem`, `/imsvc`, `/external:I`, the
compiler's own include directory, and so the MSVC STL), or included by a relative name from such a
header, gets no warnings, as in clang; errors there are still reported. The warnings so far:

- **`-Wunused-variable`**: a variable that only this file can name (`static`, or in an unnamed namespace) and nothing does, unless it is
  `const`, and a local variable of scalar, enum, pointer or member-pointer type (or an array of one, or a reference
  to what is named) that is never used, unless its own type is marked unused
  (lambdas, member functions and local classes included; not in templates). Not the variable of an `if`,
  `while`, `for` or `switch` condition, which `-Wunused-but-set-variable` tells; a range-for's is warned of.
- **`-Wunused-const-variable`** (also under `-Wunused-variable`, `-Wunused` and `-Wall`): the same of a `const` or `constexpr` variable that only
  this file can name.
- **More that nothing uses** (under `-Wunused` and `-Wall` too): `-Wunused-lambda-capture`, `-Wunused-local-typedef` and
  `-Wunused-private-field` (a private field that only a constructor's initializers name, of a class whose members are all defined in the file).
- **`-Wreorder-ctor`** (also under `-Wall`): member and base initializers not written in the order they run.
- **`-Wreturn-type`** also says that a function that returns a value can reach its end, where the statements' shape
  makes that certain. A `switch` at the end is warned of where it has no `default` and is not over an enumeration, or where
  its `default` breaks out of it. After a call it is told only where every function called is known to return.
- **`-Wparentheses`**: an assignment as a condition without a second pair of parentheses, a dangling `else`,
  and `x + ok ? 1 : 2`, which adds before it chooses.
- **The warnings that find bugs**, each only where it is certain: `-Winfinite-recursion` (a call of itself before any
  other call, jump or branch), `-Wreturn-stack-address`, `-Wsizeof-pointer-memaccess`, `-Wdynamic-class-memaccess`,
  `-Wself-assign`, `-Wmismatched-new-delete` (a local's own initializer), `-Wrange-loop-construct` (a `const` copy of
  a class that is not trivially copyable), `-Woverloaded-virtual`, `-Wdivision-by-zero` and `-Wshift-count-overflow`
  (a literal), `-Wstring-plus-int`, `-Wempty-body` (a `;` on the line of the `)`, of a `switch`, of an `if` with no `else`, of a range-based `for`, or
  of a loop that a `{` or a statement set further in follows), and `-Wreturn-type` of a
  lambda that writes a built-in type or leaves its result to be deduced. A divisor may also be made of literals (`1 - 1`), or a `const` variable that is 0. Not in templates,
  but for the division and the shift, which are looked at in each instance and only where they can be reached.
- **Slips and dead code**, not in templates: `-Wunreachable-code` (the statement after a `return`, `break`,
  `continue`, `goto`, `throw`, or an `if` whose two sides do; not one a macro wrote, and as in clang only in the file
  compiled, not in what it includes, so not in a unity file's sources) with `-aggressive` also a dead
  `break` or `return`, the `-parentheses` of `!a == b`, `a & b | c`, `a << b + c` and `a < b < c`, `-Wself-assign-field`,
  `-Wself-move` (`std::move`), `-Wsizeof-pointer-div`, `-Wsizeof-array-div`, `-Wsizeof-array-argument`,
  `-Wstring-compare`, `-Wswitch-bool`, `-Warray-bounds` (a constant index outside the array) and `-Wuninitialized` (a variable in its own
  initializer, a member used in a constructor's initializers before it is set, and, with `-Wuninitialized` or `-Wall`, a local that the first
  statement to name it reads; not yet what takes following a function's paths).
- More of what Unreal's `/W4` turns on, not in templates: the `-parentheses` of `a || b && c`, `x & 1 == 0`, `if ((a == b))` and
  `out << a == b`; `-Wreorder-init-list` (designators out of the class's order); `-Wpointer-bool-conversion` and
  `-Wundefined-bool-conversion` (`&x`, a function, an array or `this` taken as true or false); `-Wfor-loop-analysis` (a condition
  nothing in the loop changes, a variable stepped in the header and again at the end of the body).
- Also not in templates: `-Wconstant-logical-operand`, `-Wself-assign-overloaded`,
  `-Wshadow-field-in-constructor-modified` (with `-Wshadow`) and `-Wexceptions` (a handler after its base's, a `throw`
  out of a `noexcept` function).
- Also not in templates: `-Wunknown-attributes` (in `[[ ]]` and `__attribute__`) and `-Wcall-to-pure-virtual-from-ctor-dtor`.
- On with no flag, not in templates: `-Wfortify-source` (`memcpy` or `strcpy` of more than the variable, or what is left of it from the member named, holds), `-Wnonnull` (null for a
  parameter, or from a function, declared not to take or give it) and
  `-Wtautological-constant-out-of-range-compare` (`c == 300` of an `unsigned char`, `flag < 2` of a `bool`, `(a < b) > 1`).
- Also on with no flag: `-Winteger-overflow` (`1024 * 1024 * 4096`), C++20's `-Wdeprecated-enum-compare`,
  `-Wdeprecated-enum-enum-conversion`, `-Wdeprecated-anon-enum-enum-conversion`, `-Wdeprecated-enum-compare-conditional` and
  `-Wdeprecated-enum-float-conversion` (two enumerations, or one and a floating number, in one operator), and in C
  `-Wpointer-integer-compare` (`p == 1`).
- In the instances of a source file's function templates too: `-Wconstant-conversion` and `-Wliteral-conversion` (a constant
  that does not fit where it goes), `-Wimplicit-const-int-float-conversion` (`float f = 2147483647;`),
  `-Wunevaluated-expression` (`sizeof(x++)`), `-Wint-to-pointer-cast` and `-Wpointer-to-int-cast`,
  `-Wnull-dereference`, `-Wunsequenced` (the two sides of an operator), `-Wxor-used-as-pow`, `-Wshift-count-negative`,
  `-Wmemset-transposed-args`, `-Wabsolute-value`, `-Wmissing-field-initializers` and `-Wmissing-braces`.
- **Conversions that can lose something**, off unless asked for by name or with `-Wconversion` or `-Weverything`, and in template instances too:
  `-Wimplicit-int-conversion` (`char c = i;`) with `-Wshorten-64-to-32` (`int n = wide;`), where the value can need more bits than
  there are, `-Wimplicit-float-conversion` (`float f = d;`) with `-Wimplicit-int-float-conversion` (`float f = i;`, `i * 0.5f`), and
  `-Wfloat-conversion` (`int k = d;`, `if (d)`), and `-Wsign-conversion` (`unsigned u = i;`). The arguments of calls are looked at too.
- **Literals and comparisons**, on with no flag: `-Wunknown-escape-sequence` (`"\d"`), `-Wmultichar` (`'ab'`; not of four characters),
  `-Wtautological-pointer-compare` (`&x == nullptr`, an array or a function compared with null), `-Wtautological-undefined-compare`
  (`this == nullptr`, `&reference == nullptr`) and `-Wordered-compare-function-pointers` (`f < g`).
- Also on with no flag: `-Wliteral-range` (`1e39f`, which a `float` cannot hold, and `f == 0.1` of a `float`, which is never true),
  `-Wfree-nonheap-object` (`free(&x)`), `-Wignored-pragmas` (a `#pragma pack` or `vtordisp` that does nothing) and, in C++20,
  `-Wdeprecated-comma-subscript` (`a[b, c]`).
- Only by name or with `-Wtautological-compare`: `-Wtautological-bitwise-compare` (`(x & 8) == 4`) and
  `-Wtautological-overlap-compare` (`x != 2 || x != 3`).
- **`-Wignored-qualifiers`** (in `-Wextra` and `-Weverything`): a `const` or `volatile` on a returned type that is no class (`const int f();`).
- Also on with no flag: `-Winvalid-noreturn` (a `[[noreturn]]` function that can return), `-Wreturn-type-c-linkage` (an `extern "C"`
  function that returns a class C has none of), `-Wclass-conversion` (a conversion function to the class itself or to a base of it, which is
  never called), and `-Winconsistent-dllimport` and `-Wdll-attribute-on-redeclaration` (`dllimport` on a first declaration only, or
  `dllimport` or `dllexport` on a later one only; either flag turns both on or off).
- **`-Wmisleading-indentation`** (in `-Wall`): a statement indented as if the `if`, `else` or loop above it had it.
- **Rules some projects set themselves**, each off until its own flag asks for it:
  `-Wsuggest-override`, `-Wsuggest-destructor-override` and `-Winconsistent-missing-destructor-override` (an overriding function or
  destructor without `override`), `-Wnon-virtual-dtor`, `-Wswitch-enum` (an enumerator without a `case`, `default` or not),
  `-Wswitch-default` (no `default`), `-Wcovered-switch-default` (a `default` where every enumerator has its `case`) and `-Wfloat-equal`.
- The same, and with `-Weverything`: `-Wold-style-cast` (`(int)x` in C++), `-Wcast-qual` (a cast that drops a `const` or `volatile`),
  `-Wextra-semi` with `-Wc++98-compat-extra-semi`, and `-Wextra-semi-stmt` (a `;` that ends nothing), `-Wstring-conversion` (`bool b = "x";`; with `-Wconversion` too),
  `-Wzero-as-null-pointer-constant` (`int* p = 0;`), and `-Wglobal-constructors` and `-Wexit-time-destructors` (a variable whose making or
  ending runs code; not in templates).
- **Declarations**: `-Wvexing-parse` (`T x();` in a function, which declares a function), `-Wdefaulted-function-deleted`
  (`= default` of a copy, move, constructor or comparison that a member or base makes deleted), both on with no flag, and
  `-Wmismatched-tags` (`class X` of what is elsewhere `struct X`; in `-Wall`). Also on with no flag:
  `-Wmicrosoft-extra-qualification` (`void C::f();` in `C` itself), `-Wmissing-declarations` (`int;`),
  `-Wextern-initializer` (`extern int x = 1;`), `-Wmain-return-type` (`void main(void)` in C), `-Wmain` (a variable named `main`, or `return true;` from it),
  `-Winline-namespace-reopened-noninline`, `-Wmicrosoft-unqualified-friend` (`friend class B;` of a `B` in a namespace
  outside), `-Wdllexport-explicit-instantiation-decl`, `-Wuser-defined-literals` (a suffix without `_`) and
  `-Wexplicit-specialization-storage-class` (`template <> static void f<int>()`).
- On with no flag, not in templates: `-Wdeprecated-volatile` (`++v` of a volatile, a volatile parameter or result) and
  `-Wbitwise-instead-of-logical` (`f() | g()` of two truth values, comparisons among them; in C too).
- On with no flag: `-Wstring-plus-char` (`text + 'c'` of a pointer), `-Warray-compare` (`a == b` of two arrays),
  `-Wvla-cxx-extension` (`int a[n];` in C++ where `n` is no constant), and in C `-Wincompatible-library-redeclaration` (a
  function of the C library declared with other types).
- **Declarations that disagree or hide**: `-Warray-parameter` (in `-Wall`; `f(int a[2])` declared before as `f(int a[3])`),
  and only by name or with `-Weverything`, `-Wmissing-prototypes` (a function other files could call is defined, and nothing
  declared it before) and `-Wshadow-field` (a member named as one its class inherits).
- Pointers and references to temporaries: `-Wdangling` (on with no flag; an error in Unreal's newest build settings) for
  a pointer or reference left pointing into a temporary: its array member, or what a member function marked
  `[[clang::lifetimebound]]` gives of it (as `*FString`), a pointer made with `new` or captured by a lambda that is kept, what a `[[clang::lifetimebound]]` parameter of a function or constructor keeps (a string view made of a temporary string), what `return` gives of a local through them, and what
  `return` gives (`-Wreturn-stack-address`). Braced lists for aggregates and the parameters of operators are looked at too.
  So is what points into a string or container of the standard library (`make_name().c_str()`, a `string_view` of a local `string`).
  So is what a view or another `[[gsl::Pointer]]` class is made from or assigned (`view = make_name();`).
  Not yet: templates. `-Wno-dangling` turns both off, as in clang.
- Bit-fields: `-Wbitfield-constant-conversion` (on with no flag) for a constant that does not fit, and `-Wbitfield-enum-conversion`
  (on in an Unreal build, as an error) for an enumeration whose values may not. Looked at where `=` assigns one, and where its
  declaration or a constructor initializes it; not in a braced list for the class, nor in templates.
- **Moves, formats and pointers**, not in templates: `-Wpessimizing-move` and `-Wredundant-move` (`std::move` of
  what a function returns or what initialises an object), `-Wformat-security` (a variable as the only argument of a
  printf-like call), `-Wchar-subscripts`, `-Wbool-operation` (`~` of a `bool`) and `-Wdelete-incomplete` (a class
  never defined).
- **`#pragma clang diagnostic ignored`** turns each of these off, as it does the others.
- **`-Wmacro-redefined`** and **`-Wextra-tokens`** (after `#else` and `#endif`): found by the preprocessor, so
  reported in headers too.
- **`-Wcomment`** (in `-Wall`): a `/*` inside a comment, and a `//` comment that a `\` at its end carries on to the next line. Also the
  preprocessor's.
- **`-Wundef`** (also under `-Weverything`): a name that is no macro where `#if` or `#elif` evaluates it, outside
  system headers. `#pragma clang diagnostic` turns it off and on. The preprocessor finds these, so they are reported
  in every file, headers too.
- **`-Wdelete-non-virtual-dtor`** (also under `-Wall`): `delete` of a pointer to a class that has
  virtual functions, is not `final` and has no virtual destructor. The abstract-class part
  (`-Wdelete-abstract-non-virtual-dtor`) is on by default in clang, and the clang-verify harness
  passes it. Not in templates or lambdas, nor `delete[]`.
- **`-Wshadow`** (also under `-Weverything`): a local variable, parameter, structured binding or enumerator with the name of one of an
  enclosing block or function, of a member of the class its function is a member of, or of a variable of
  the namespace around it. What a lambda's body hides outside the lambda is told only where the lambda captures it (a field, where it
  captures `this`). Not a constructor's parameter, unless it hides a field and is changed
  (`-Wshadow-field-in-constructor-modified`), and not a handler's variable. In templates from C++20 on.
- **`-Wunused-parameter`**: a named parameter of a defined function (templates included) that is
  never used; not a pack, or a parameter with attributes. `#pragma unused(a, b)` marks the parameters
  and variables of these names that it stands below as used, and no others in the file.
- **`-Wunused-comparison`** (also under `-Wunused`, `-Wunused-value`, `-Wall` and
  `-Weverything`): a statement that compares and throws the answer away (`x == 1;`), built in or
  by an operator that returns a value. Not where a macro wrote the operator; not in templates or lambdas. The clang-verify harness passes it, as clang has it
  on by default.
- **`-Wunused-but-set-variable`** (also under `-Wunused` and `-Wall`): a local of scalar, enum
  or pointer type (in C a structure too) that is given values and never read (`x = 1;`, `x += 2;`,
  `x++;`), or that a condition declares and nothing names (`if (int* p = f()) {}`). A step or compound assignment of a volatile object
  reads it. Not in templates.
- **`-Wunused-but-set-parameter`** (in `-Wextra` and `-Weverything`): the same of a parameter.
- **`-Wunused-label`**: a label that no `goto` names.
- **`-Wunused-function`** (also under `-Wunused` and `-Wall`): a `static` function, or one in an unnamed namespace, of the file
  compiled, whose name stands nowhere else.
- **`-Wformat`**: a printf-family call (or a function declared `format(printf, n, m)`) whose
  literal format has more or fewer conversions than arguments, or an argument whose type does
  not fit its conversion; for scanf-family calls, the count and a non-pointer argument. A scoped enumeration given to
  printf is told only under `-Wformat-pedantic`.
- **`-Wignored-attributes`**: an attribute on a kind of declaration it does nothing for: a function-only one (`leaf`,
  `noduplicate`, `returns_twice`, `no_stack_protector`, `noinline`, `force_align_arg_pointer`, `malloc`) on a variable,
  `[[nodiscard]]` of a function that returns nothing, `__declspec(novtable)` on what is no class, and others.
  Part of `-Weverything` only; the clang-verify harness passes it, as clang has it on by default.
- **`-Wunused-value`** (also under `-Wunused` and `-Weverything`): an expression
  statement made of names, literals and operators with no effect (`x + 1;`, `box->i;`, and in C `a ? : b;` and
  `(T *)0;`); not a volatile object, a call, an assignment, an increment or a cast to `void`.
  The clang-verify harness passes it, as clang has it on by default.
- **`-Wunused-result`** (also under `-Wunused`, `-Wunused-value`, `-Wall` and
  `-Weverything`; a temporary made by a constructor is here too, where clang has it under
  `-Wunused-value`): a statement that throws away what a `[[nodiscard]]` or `warn_unused_result` function returns, a value of a class
  or enumeration marked so, or a temporary made by a `[[nodiscard]]` constructor. `(void)` says it
  is meant. Not in templates or lambdas, and not of a conversion function. The clang-verify harness
  passes it, as clang has it on by default.
- **`-Wsign-compare`** (in `-Wextra` and `-Weverything`): a comparison of a signed integer that
  may be negative with an unsigned one, where the signed one is converted to unsigned.
- **`-Wtautological-compare`** (in `-Wall`, `-Wextra` and `-Weverything`; also
  `-Wself-compare`): a variable or parameter compared with itself (not floating point or
  volatile), and a comparison of two different local arrays. The clang-verify harness passes it,
  as clang has it on by default.
- **`-Winaccessible-base`** (in `-Wall`, `-Wextra` and `-Weverything`): a direct base class that
  is also a base of another base (`struct D : B, A {}` where `B` has an `A`), so that no
  conversion can name it. Not classes made from templates yet. The clang-verify harness passes
  it, as clang has it on by default.
- **`-Wimplicit-fallthrough`**: a case label reached by running on from the case before it;
  `[[fallthrough]]` stops it. Not part of `-Wall` or `-Wextra`, as in clang.
- **`-Wdeprecated-copy`** and its `-with-dtor`, `-with-user-provided-copy` and
  `-with-user-provided-dtor` forms (all under `-Wdeprecated`): a copy made by the implicit copy
  constructor of a class that declares a copy assignment operator or a destructor.
- **`-Wdeprecated-declarations`** (also under `-Wdeprecated`): a use by name of a function,
  variable, member or enumerator marked `[[deprecated]]`, `__attribute__((deprecated))` or `__declspec(deprecated)`,
  outside a deprecated function. `#pragma clang diagnostic` / `#pragma GCC diagnostic`
  `push`, `pop`, `ignored` and `warning`, and MSVC's `#pragma warning(push | pop | disable |
  default : 4996)`, turn it off and on in a region. Members, enumerators, the function a call or an operator
  chooses, a function whose address is taken, and a class, typedef, alias or enumeration
  named in a declaration or as a base class are covered, class templates, their specializations and alias templates among them.

One check is an error rather than a warning, as in clang: a list initializer of a number
(`T x{e}`, `T x = {e}`, an array's elements) that narrows a variable, parameter or member of a
wider or other type, or a `case` whose value the type of its `switch` cannot hold (`case -1:` of an unsigned one).
`-Wno-c++11-narrowing` or `-Wno-narrowing` turns it off. Five more errors can be turned off by a flag: a `##` that makes no token
(`-Wno-invalid-token-paste`), a specialization of a template marked `[[clang::no_specializations]]` (`-Wno-invalid-specialization`),
`static const float x = 1.0f;` in a class, which has to be `constexpr` (`-Wno-static-float-init`), in C a parameter of an old-style
definition that nothing declares (`-Wno-implicit-int`), and an object of a class with its own copy constructor or destructor given to `...`, as in `printf("%s", s)` (`-Wno-non-pod-varargs`).

### Mangled names

`sema_mangle.cpp` writes the name a function or a variable has in an object file, the Microsoft
way, as cl.exe and clang-cl do: `?f@S@N@@QEBAHH@Z` for `int N::S::f(int) const`. It is the
first thing code generation needs, and it is checked on its own.

A name is `?`, the entity's own name (an operator's code for an operator function, `?0` and
`?1` for a constructor and a destructor), the names of what it is inside from the innermost
out, `@`, and then what it is. For a function: `Y` for one that is not a member, or a letter
for a member's access and whether it is static or virtual, then for a non-static member `E`
and the qualifiers of `this`; the calling convention (`A`, or `Q` for `__vectorcall`); the return type (a class or an enum
returned by value with its qualifiers before it, `?A`); and the parameter types, `X` if there
are none, `Z` after an ellipsis. For a variable: `3`, or its access if it is a static member,
its type, and after a pointer or a reference `E` and the qualifiers of what it points to. A
name or a parameter type written before is written again as one digit, its place among the
first ten.

A class template's specialization as a type is `?$`, the template's name, its arguments and
`@`, then the scopes as for any class: `TArray<int>` is `V?$TArray@H@@` or `U?$TArray@H@@`. A
type argument is written as a type, with `$$C` and its qualifiers before one that has them; a
value as `$0` and the number (`A@` for zero, `?` before a negative one); a pack's arguments
one after another, `$$V` if it has none. Names and types inside the specialization's name are
numbered apart from those around it, and the whole is then one name there, written by its
place if it comes again.

A member of a class template's specialization is named in its instance
(`sema_mangle(decl, inst)`): its types are read with the instance's arguments, and the
specialization is one of its scopes, `?Num@?$TArray@H@@QEBAHXZ`. A class or an enum inside a
specialization is named by its own name with the specialization among its scopes.
`jcc-frontend --mangle` lays every record out and types every body first, and then names the
functions and static variables of each specialization that instantiated.

A function template's specialization is `??$`, the template's name, its arguments and `@`
where a function has its name: `??$Swap@H@@YAXAEAH0@Z` for `Swap<int>(int&, int&)`, and
`??$Add@N@?$TArray@H@@QEAAXAEBN@Z` for a member template of a specialization. The arguments
are those of the template's own parameters, deduced or written. As for a class template, the
names and types inside are numbered apart; unlike one, the whole is not a name that can be
written by its place later. The function's type is read in the instance, so it is the
specialization's. `jcc-frontend --mangle` names the specializations that calls resolved to and
that have a body (`Sema::body_insts`).

A pointer or a reference to an array is `AY`, how many bounds the array has, each bound, and
the element with `$$C` and its qualifiers before one that has them: `int (*)[4]` is `PEAY03H`
and `const char (&)[2][3]` is `AEAY112$$CBD`. A pointer that is pointed to says its own
qualifiers again in its letter: `int* const*` is `PEBQEAH`.

Things the first runs on real headers taught, each now a unit case:

- A function's name is its first declaration's: the parameters as written there, and whether
  it is `static` (`void f(const char* p);` defined later with `const char* const p` is `PEBD`;
  one declared in `extern "C"` and defined later as `static inline` keeps its C name).
- An array parameter, `T a[]`, is `T* const` in a name: `QEA`.

- A parameter that is a pointer keeps the qualifiers it is declared with (`T* const p` is
  `QEA`, not `PEA`), though they are no part of the function's type. They are read from the
  parameter's declaration.
- An earlier parameter type is named by its place only if it is the same type as declared:
  `size_t` and `const size_t` are two, though both are written `_K`.
- A function declared `static` inside `extern "C"` is mangled: C linkage is for names other
  translation units can see.

The parser records what this needs and did not keep: the access each member is declared with
(`kDeclPrivate`, `kDeclProtected`, `kDeclPublic` in `Decl::reserved`) and whether a
declaration is inside `extern "C"` (`kDeclCLinkage`).

A conversion function is `??B`, and the type it converts to is its return type:
`??BFName@@QEBA_NXZ` for `FName::operator bool() const`. A friend declared in a class is a
member of the namespace around the class. A member function is virtual if it says `virtual`,
`override` or `final`, or if it overrides a virtual function of a base without saying so
(`function_facts`, which the layout's vtables already use); where a base that could decide
that is not known, the function is not named. An unnamed namespace is `?A0x` and eight digits
that tell one translation unit's from another's: ours are a hash of the main file's name,
clang's another hash of it, and since nothing outside the translation unit can name what is
inside, the comparison ignores the digits.

Not mangled yet, and not guessed: a variable template's specialization, an explicit
specialization of a function template (calls to one are named as the primary template's
specialization, which is the same name, but its body is the primary's), a conversion function
template, a friend of a class template, a template argument that is a template, an array or a
function, an array that is not pointed to, member pointers, and anything in a function.

`tools/sema/gen_mangle_cases.py` checks `tests/sema/mangle_cases.txt` against the
`mangledName` of each declaration in clang's JSON syntax tree (`-Xclang -ast-dump=json`): every
name ours writes must be one of clang's. 11 cases, 271 names. On the C and C++ runtime headers
(`<cmath>`, `<cstring>`, `<atomic>`, `<new>`, `<string>`, `<vector>`, `<memory>`,
`<functional>`, `<chrono>`) and a function that uses them, 7,853 of the 7,914 names ours
writes are clang's (a destructor compared as the tool compares it), 386 of them function
templates' specializations. The other 61 are of specializations clang's tree does not have:
21 function templates' and 40 members of class templates'. They were more while both
branches of an `if constexpr` were typed in an instance (`_UIntegral_to_buff<char, int>` came
from the branch of `_Integral_to_string<char, int>` that is for unsigned types). The 61 were
not each traced to a cause.

Typing `<chrono>` used not to end. `_Is_valid_type<_Ty>` calls itself with arguments that are
written, `_Is_valid_type<month>`, and a written argument is a new type each time it is read,
so each call looked like a specialization not seen before and asked for one more body. The
bodies wanted are now told apart by their arguments' canonical types.

### Tables of virtual functions

`sema_vtable_at` gives a table of virtual functions of a class, the Microsoft way, by where its
pointer is in an object, and `sema_vtable_place` the table and the slot of one function. A virtual
call needs the slot; the table itself is what a constructor stores in the object.

The table of a class begins as the table of its first base that has one (the layout's primary
base), and the class's own virtual functions then change it: one that overrides a function
already in the table takes that function's slot, and one that overrides nothing gets a new
slot at the end. The order the class's own functions are taken in is not the order they are
declared in: the functions of one name are together, at the place the first function of that
name is declared (virtual or not), and among themselves in the reverse of the order they are
declared in. A destructor has one slot, for the destructor that `delete` calls (`??_G`), and a
class that declares no destructor still has its own there. A pure function's slot calls
`_purecall`.

A class with several bases that have tables has a table for each (`sema_vtables`): the one at
its start, which its primary base's chain brought in (or its own, with no polymorphic base),
then each other base's at that base's place, recursively. `sema_vtable_at` gives the slots of
the one at an offset: a base's table with the class's overriders in place, and its own
destructor in the destructor's slot. A virtual function takes "this" where the first table
that has its slot is (`sema_vtable_place`): an override of only a later base's function is
given a pointer to that base, as Microsoft's ABI has it, and moves it back to the object's
start itself. Virtual bases are not followed.

`jcc-frontend --vtables` writes each such table: its mangled name (`??_7S@@6B@`) and each slot's
function's mangled name. clang's IR has the tables it emits in the same form, so they are
compared slot for slot: `tools/sema/gen_vtable_cases.py` for `tests/sema/vtable_cases.txt`
(2 cases, 19 tables, all identical), and `tools/sema/compare_vtables.py` on the benchmark:

| 72 compiles | |
|---|---:|
| Tables both have, every slot the same function | 339 |
| Different | 0 |
| Ours only: clang did not emit the table in that compile | 61,171 |
| clang's only: classes with more than one table, which the dump does not write (checked by the IR cases) | 525 |

Every slot of the 339 has a function ours has a mangled name for. The comparison found two things in the names, not the slots: the destructor
slot of a class template's specialization was named without its arguments, and `__restrict`
on a pointer or a reference parameter was not written (`PEIB`, `AEIB`).

### How clang names a specialization

A record's name is how the comparison finds it, so it has to be clang's, and clang's rules are
not all obvious:

- Arguments are printed canonically, with keywords (`TArray<struct FFoo *>`), and `> >` closes
  nested lists.
- Trailing arguments that are their parameters' defaults are left out. A type is left out
  whenever it is the default. A value is left out only if the first mention of the
  specialization that clang saw did not write it: clang compares a written value with the
  default's expression, which is never the same thing. Which mention comes first depends on the
  order clang instantiates in, which we do not reproduce, so `jcc-frontend` writes such an argument
  between `` `[ `` and `` ]` `` and the comparison accepts the name with or without it
  (`SemaOptions::mark_defaulted_values`; without the option the mention we saw first decides).
- An explicit specialization's own name has its arguments as its declaration writes them
  (`TIsIntegral<_Bool>` from `bool`, `InternalLinkType<5 - CounterBase>`,
  `TBaseStructure< ::FVector>`), but as a scope in another name it has them canonically.
- An enum value is printed as its enumerator if one has the value, else as a number.

### Speed

`jcc-frontend` analyses the 72 compiles in one process and on one thread: 19 s of CPU to preprocess
and parse and 9 s for semantic analysis, its instantiations included. Typing the
expressions of every function body instead (`--types`, which lays out only the records the
expressions ask about) and the bodies of the instances they call takes 34.6 s. That is 40
million expressions, every body of every header in each compile whether or not anything calls
it, so under a microsecond each; a compile that only types what it emits code for will type
far fewer. Timers around the larger functions put about a third of it in overload resolution's
candidates (every `operator==` in sight is looked at for each comparison of a class), a sixth
in deducing template arguments and a tenth in Unreal's concepts. What `resolve_operator` answers is remembered by the operator, the
namespace it is used in and its operands' types, which halves the candidates looked at and
takes 1.6 s off; an index of candidates by parameter type would take more. clang-cl took
1,150 s of CPU for the same compiles with the layout dump, but its time includes everything
clang does and ours leaves out, so the two numbers say little yet.

### Known differences from clang

- **Where templates are instantiated.** Only where a layout or a constant needs one (above).
  Instantiating a class does not instantiate its members' declarations.
- **Expressions** that depend on a template's parameters, lambdas themselves, and calls and
  operators that a function template with a parameter pack could take have no type (above).
- **Overload resolution** takes a function declared only as a friend for visible to a call whose
  name the parser resolved to it.
- **`__unaligned`** on a pointer is not part of its type.
- **An unnamed class written by a macro** is named by the line in the macro's definition, not
  the line the macro is used on.

## Code generation (`src/ir`)

`ir_emit_module` writes a translation unit's LLVM module as text: what clang's own front end
would hand LLVM for the same source, so the driver can give LLVM the module and skip
clang's front end. (An IR of our own between the tree and LLVM, for an optimizer of our own,
is a later step; nothing here needs it yet.)

The module is written as clang writes one at `-O0`: every parameter and local has a stack
slot (`alloca`, all at the function's start) that is loaded and stored, and LLVM's passes
make registers of them. Names are the Microsoft mangled names, so a function generated here
links against one clang compiled. A bool is one bit as a value and a byte in memory.

Each expression is generated from its node and the type semantic analysis gave it
(`body_expr`), and each call from the function overload resolution chose (`body_callee`). The
conversions the language applies without their being written have no nodes in our tree, so
they are worked out from the two types: the usual arithmetic conversions between the
operands of an operator, an argument to its parameter's type, a returned value to the
function's, a condition to bool, an array to a pointer to its first element.

It is built up one kind of function at a time, and nothing is guessed: a function that uses
something not generated yet is left out whole, with a line in the module that says what
stopped it (`; not generated: <name>: a string literal`).

**Generated so far.** Functions of namespaces that are not templates, with parameters, locals
and results of integer, bool, enum, floating, pointer and reference type, and local arrays of
those. The arithmetic, bitwise, shift, comparison, logical, assignment, increment,
conditional, comma, cast, subscript, indirection and address operators on them, pointer
arithmetic included. Calls of such functions by name, recursion and functions that take any
number of arguments included. `if`, `while`, `do`, `for`, `switch`, `return`, `break`,
`continue`. String literals, which become constants of the module: the escapes are decoded
here, and the length must be the one semantic analysis gave the literal's type. A literal of
wider characters (`L"..."`, which is what `TEXT("...")` is, `u"..."`, `U"..."`) is an array
of 16 or 32 bit numbers: the source's UTF-8 is decoded and written as UTF-16 or UTF-32, a
`\u` or `\U` name likewise, and a `\x` escape is one unit as written. An array of characters
declared with a string literal is the literal's characters copied in, with zeros after them.
`__extension__ x` is x, and a compound literal `(T){a, b}` is a vector with those elements, a
number, or a plain class in a temporary slot (semantic analysis gives it the type T). A
`constexpr` variable of a namespace whose value semantic analysis does not work out, a vector
most of all (`GlobalVectorConstants::FloatOne` is
`MakeVectorRegisterFloatConstant(1.f, 1.f, 1.f, 1.f)`), is what its initializer computes,
generated where the variable is used and typed where it is declared
(`body_begin_variable`); LLVM folds it. One of class type is made the same way in a temporary
slot. A const variable declared `extern` (here or before) is a name other object files use
and is used by it (`variable_is_extern`), and a variable declared `__declspec(dllimport)` is
declared `dllimport`, since data in another module's DLL is reached through the address the
loader fills in.

A bit-field is an lvalue with a width and a shift (`Val::bit_width`, `bit_shift`) at the
address of the byte its lowest bit is in. Reading one loads the whole bytes that hold it (an
integer of 8 to 64 bits, which never reaches past the unit the field is in), moves it down,
cuts it to its width and widens it by its sign; as a value it is promoted as the language
says, to `int` if it is narrower than one (`load`). Writing one reads those bytes, replaces
its bits and writes them back (`store_in`). Where an object is filled member by member (a
list of initializers, a constructor's initializers, a default member initializer, a copy that
is not of the bytes) a bit-field is written the same way (`store_member`), and something
that would take its address (a reference bound to it) gets its value in a temporary.

A constructor's initializers (`member_initializers`, `init_members`): the bases, then each
member in order from the initializer written for it or its own default one. A member of an
unnamed struct or union inside the class is initialized as one of the class's own, found by
its name, and of a union's members only the one given a value is made, which is also how a
union's own constructor works. `: T(args)` naming the class itself hands the whole object to
that constructor. A list of initializers for a union fills its first member. A conditional
whose result is an object of a plain class is one of two objects where both operands are
lvalues, and otherwise is made in a temporary slot by whichever operand is chosen. A static
member declared in its class with no value there is defined elsewhere and used by its
mangled name; a floating variable of a namespace or a class defined with a literal is that
number. `__asm__ volatile("nop")`, which the compiler's `__nop` is, is that instruction.
A base may be named by a typedef of it in a constructor's initializers (`: Super(Other)`),
and `m(x)` for which no constructor of m's class is called (x is a call that returns one)
fills m with x. A member of a base that is a template's instance has its type read in that
instance (`field_place` gives it). The atomic operations are `atomicrmw`, `load atomic`,
`store atomic` and `cmpxchg`, always in the strictest order, which satisfies any that is
asked for; a compare-exchange that does not exchange stores what it found in `*expected`.
A local array of objects declared with no initializer has each element made in order, as an
object declared alone would be (up to 64 elements).

`new` and `delete` (`new_expr`, `delete_expr`). `new T`, `new T(args)` and `new T{args}` call
the global `operator new` with the object's size and make the object there as a variable of
that type would be made; `new T[n]` calls the array form with n times the size, and
`new T[n]()` fills it with zeros. `new (p) T(args)` with one placement argument that is a
pointer is the form that allocates nothing: the object is made at p. `delete p` does nothing
for a null pointer; else it ends the object (its destructor, or its members' and bases') and
gives the memory to the sized `operator delete`, as clang does here. `delete[] p` calls the
array form. `new T[n]{a, b}` makes the first objects from the initializers and the rest by the
default constructor, and `new T[]{a, b}` takes its length from the list. Where the allocation
function is declared `noexcept`, and so may return null (`new (std::nothrow) T`), a null
pointer gets no object made at it. `::new` and `::delete` call the global functions even for
a class with its own.

Lambdas (`lambda_expr`, `emit_lambda`, `closure_call`). A lambda is a closure object and a
function. The object holds what the lambda captures: for a variable captured by reference
its address, for one captured by copy the copy, and the enclosing function's `this` if the
lambda captures it, in the place where the capture list names it or the body first uses it.
What it captures is found in its body (`find_captures`): every local variable or
parameter declared outside it that the body names, or that a lambda inside it names, by
reference if the capture list says so (`[&]`, `[&x]`) and by copy otherwise; a capture with
an initializer, `[n = expr]`, is the list's own variable. A constant integer whose value alone
is read is not captured, unless the list names it or an expression that depends on the
lambda's `auto` parameters does. The layout is meant to be clang's, since an object file clang
made may define the same inline function. The function's name is this module's own
business: `lambda.<number>`, internal. That function takes the closure's address first. In its
body a captured variable is reached through a slot that holds its address (the variable's,
or the closure's copy's), and `this` is the one the closure holds. It is written before the
function it is in: that function's text so far is set aside and put back after it
(`Emit::fn_start`), so a lambda that cannot be generated takes the enclosing function with
it and leaves nothing behind. A call of a closure, where the lambda is written or through
`auto f = [...] { ... };`, is a call of that function (`emit_call` with `Emit::closure`).
A variable that holds a closure is as many bytes as the closure, copied.

Semantic analysis gives the result of a lambda written `-> decltype(auto)` as decltype has
it: a reference for an lvalue, which is what Unreal's `CHARTEXT` returns a string literal
as. `(void)x` works x out and makes nothing of it, a lambda that is never called included.

An object where a number or a pointer is wanted (`through_conversion`): its class's
conversion function is called, the one semantic analysis types the expression by. As a condition an `explicit operator bool`
counts too. A conversion function's own definition returns the type it is named by.

A variable template's specialization, `v<args>`, is a variable of the declared type with
the arguments (`variable_instance` in semantic analysis, `variable_template_instance`), and
its mangled name has the arguments as a function template's has. Every object file that
names it defines it and the program keeps one (`linkonce_odr`, in a comdat). It is defined
here where its initializer is nothing or zero and its type needs no table of virtual
functions and no destructor, which is what Unreal's `ensure` needs: each `ensure` keeps a
`bGEnsureHasExecuted<hash>`, a `std::atomic<uint8>`, where the hash is of the file's name
and the line. For that hash constant evaluation reads a string literal given to a constexpr
call (an array among the call's own, `eval_string`), follows a pointer through it (`*p++`),
and runs a loop whose condition declares a variable. The names come out as clang's: on the
benchmark's compiles every `bGEnsureHasExecuted` both write for the same line is the same.

`decltype(expression)` written in no function, in an instance of a template (an alias
template's own type most of all: `template <class A> using TAllocatorSizeType_T =
decltype(std::declval<A&>().GetInitialCapacity());`), is the type of the expression typed in
that instance (`decltype_type`). `TArray` passes that type to `ReallocTo` and its kind, which
is what every growing or shrinking array calls.

A call that is not resolved to a function says why in the reason the function is left out
for (`body_call_why`): a function template whose arguments are not deduced, a conversion
that is not judged, no best candidate, nothing that can take the arguments.

Unreal checks a format string against its arguments while compiling:
`AssertFormatStatus<Result.Status, ...>()`, where `Result` is what a constexpr parse of the
format string gives. That parse is not run here. A program that compiles has the status Ok,
whose specialization does nothing (every other one fails a static_assert), so the call is
generated as nothing: this is knowledge of that one function, by its name and its namespace
(`FormatStringSan`). A `constexpr` local variable that no expression of the function names
(it is read only in template arguments or a static_assert, as that `Result` is) is not made.

A destructor called by its name, `p->~T()`, `x.~T()` and `p->T::~T()` (which is how `TArray`
ends its elements, through a typedef of the element type), is a call of nothing as far as
semantic analysis goes, and the object is ended where it is: its destructor, or its members'
and bases', and nothing at all for a number or a pointer. Not named with its class, a
virtual destructor is the object's own class's, called through its table.

In a class template's instance, a data member the class takes from a base with
`using Base::m;` is the member of the base as that instance has it (`through_using` first:
the parser takes the name for the member of the base template as written, with no
arguments). `TSparseArray` takes `Data` and `AllocationFlags` from `TSparseArrayBase` so.

A static local variable (`static_local`) is one object for the program: in the module, not
in the function's frame. In a function other object files may define too (an inline one, a
template's instance) it has the name clang gives it, `?v@?1??f@@YAHXZ@4HA` (the variable,
the block it is in, the function's whole name, the type: `sema_mangle_static_local`), and is
`linkonce_odr` in a comdat, so that the program keeps one; that name is known for a variable
in the function's outermost block. In any other function it is internal. Generated: a
variable whose first value is known while compiling, which is a number or a pointer with a
constant initializer or none, or an object or an array of plain bytes with none. One made
the first time through (the guarded kind) is described below.

"x->m" where x is an object goes through its class's `operator->` (`arrow_object`), and
through the `operator->` of what that returns if it is an object again, down to a pointer.
Semantic analysis says which function (`body_arrow_function`); the object must be one with an
address, not a temporary. Before this, such an expression was only generated when the class
also had a conversion function to the same pointer, which is what `TObjectPtr` has and a
handle class with only `operator->` does not.

A local variable declared with `auto` has the type its initializer gives it
(`body_auto_type`: "auto", "const auto", "auto&", "auto*" and "auto&&" of an lvalue), and is
then made as any other local of that type.

"a == b" where both are of a class that takes `operator==` from a base, as a member, has two
candidates that are one function: as written, and with the operands swapped, and in each the
one operand becomes the base as the object and the other as the argument. That is the
operator as written (`compare_candidates`), not an ambiguity.

What the standard library's `std::atomic` is written with is the compiler's own, and is
instructions, not calls (`builtin_expr`), whether or not a header declares the names (no
such function is in any library):

- `__iso_volatile_load32(p)` and `__iso_volatile_store32(p, v)`, and those of 8, 16 and 64
  bits: a volatile load and store.
- `_InterlockedExchange`, `_InterlockedExchangeAdd`, `_InterlockedAnd`, `_InterlockedOr` and
  `_InterlockedXor` give what was there (`atomicrmw`); `_InterlockedIncrement` and
  `_InterlockedDecrement` what is there now; `_InterlockedCompareExchange` what was there
  (`cmpxchg`). Each is on a long, or on what its name ends with: 8, 16, 64, or `Pointer`.
- `__builtin_addressof(x)` is x's address whatever `operator&` its class has.
- `__builtin_bit_cast(T, x)` is x's bytes read as a T, for a T that is a number, an enum or a
  pointer, as many bytes as x.

A condition that declares a variable, "if (T* x = f())" (`declared_condition`): the variable
is declared as a statement would declare it, and the condition is the variable as a bool,
through its class's conversion function if it is an object. In an `if` it lasts to the end
of the statement, both branches, and is ended there. In a `while` or a `for` it is made anew each time
round, and ended before the next.

"using ::operator>=;" in a namespace names the global operator functions of that name
(`add_scope_candidates`; the parser names no declaration for an operator, so the global
scope's are looked up). Unreal writes it in namespace UE for each comparison
(`UE_OPS_NAMESPACE_VISIBLE`), so that its global comparison templates are found from inside
namespaces that have operators of their own. Not followed, the using-declaration itself
stood as a candidate nothing could be said about, and every comparison of objects written
inside namespace UE was left undecided: `Ar.UEVer() >= ...` in `operator<<(FArchive&,
TVector<double>&)`, which every compile has.

An operator on objects that no function is chosen for says why, as a call does
(`body_call_why` gives what overload resolution noted, whether or not the expression then
got a type).

"new (x) T(...)" where x is not a pointer to the memory calls an operator new of the
program's with the size and x: "new (Array) T", by Unreal's `operator new(size_t, TArray&)`,
and those of its sparse arrays, sets and chunked arrays. Semantic analysis finds the
function as a call "operator new(size, x)" would and notes it for the expression
(`new_expr`); the generator calls it with the size before the arguments written
(`Emit::leading`) and makes the object in what it returns. The array form and a class's own
operator new are found the same way.

A constructor's initializer for a base may name it by a template's name and arguments,
": TBase<false>(args)": it is the base that is an instance of that template, where only one
base goes by the name. (Taken for no initializer at all, the base was made with no
arguments, which no constructor of it takes: Unreal's sparse array iterators.) An object
whose constructor is not chosen says why, as a call does.

Smaller forms, each generated as the others of its kind:

- "a != b" where only an operator== takes the operands is "!(a == b)", and an operator==
  chosen with its operands the other way round ("x == a" by a's operator==(x)) is called
  that way round. Semantic analysis says which (`OverloadResult::reversed`,
  `body_operator_reversed`).
- A static member of a class template that is a constant whose value is known where it is
  named is that value (`TBitArray`'s `NumBitsPerDWORD`).
- "(T&)x" where T is not a base of x's class is the same bytes taken for a T, as
  reinterpret_cast is; where T is derived from it, the object x is the base's part of.
- A constructor that hands over to another by the class's template name and arguments,
  ": TVector2<T>(a, b)".
- "delete p" where p's class has a virtual destructor calls the function in the destructor
  slot of the object's table, which ends the object as its own class and frees it.
- An object made from a value of a class derived from its own is a copy of that value's
  base part (`value_into`): "Base b = Derived(x);", and a Derived given where a Base is
  taken by value.

A range-based for, "for (T x : r) body", is the statements the language says it stands for
(`RangeFor`, `range_for_info`, `range_for_statement`): the iterator and the end are kept in
slots of the frame, and each time round "it != end" is asked, x is made from "*it", the
body runs, and "++it". For an array these are addresses and the built-in operators. For an
object, begin and end are its class's members of those names, and each operator is the
function overload resolution chooses for an iterator and an end of those types, or the
built-in one where both are pointers; "it != end" may be by an operator==, turned around. A
variable declared `auto` there has the type an element gives it (`auto_source`; the
statement that declares a variable is found through `Sema::range_vars`, filled once). The
calls are of functions with operands already worked out, which no expression stands for
(`call_given`). Not followed: begin and end found outside the class, and a range that is a
temporary.

A structured binding, "auto& [a, b] = x;" or "for (const auto& [Key, Value] : Map)", is a
variable with no name, the Decomposition, declared as a variable of type `auto` would be (an
array by value is copied, not decayed), and a name for each part of it (`binding_of`): an
element of an array; for a class that `std::tuple_size<E>` has a value for, what `get<i>`
returns, found as a call would find it, with `std::tuple_element<i, E>::type` the name's type
(TTuple, TPair and std::pair are such classes); otherwise the class's own members, in order.
Each name has a slot holding the address of what it names, given when the Decomposition is
made (`bind_names`). What `get<i>` returns by value is kept in a temporary that lasts as long as
the name. A binding may be static or stand outside a function; its hidden variable is then the
module's ("?$S1@..."). A `thread_local` one inside a function is not generated.

A static local variable whose first value is not known while compiling is made the first
time its declaration is come to, as the C++ runtime's guard arranges for threads (as clang
does it): the guard is 0 until then; if it is behind the thread's epoch,
`_Init_thread_header` waits for a thread that is making the variable and says, with -1,
whether this one must; the variable is made where it is, in the module, as a local of the
frame would be made; `_Init_thread_footer` marks it made. One with a destructor is given to
`atexit`, by a function of the module's that ends it. In a function other object files may
define, the guard is shared with the variable, named after it ("?$TSS0@", what the variable
is in, "@4HA"; the number is ours, the count of such variables in the function, and may
differ from clang's).

"A && B" in a constant expression where A needs an answer that is being worked out and B
cannot be written with the arguments at hand is that the arguments do not fit, which is an
answer (`eval`): `TIsUECoreVariant<T, U>`'s specializations ask `TIsUECoreVariant<T>::Value
&& std::is_same<U, typename T::FReal>::value`, and for a T with no FReal the first is the
very question being asked.

An argument "pattern..." in a call is an argument for each element of the packs its pattern
names (`PackUse`, `body_pack_use`): the template parameter packs that have arguments in the
instance, and the function's own parameter pack. The pattern is typed, and generated, once
for each element, between `body_pack_begin` and `body_pack_end`, which make the packs' names
stand for that element; what is kept for a node is kept for each element apart
(`Typer::pack_at` is part of `node_key`). A function parameter pack is, in an instance, as
many parameters as the function's type there has beyond its other parameters
(`param_pack_range`), each with a slot of its own; its name inside a pattern is the parameter
the element is. `sizeof...(args)` is that count. A pack may stand in
the arguments of a call or of a constructor, in a list of initializers and in a fold expression.

A call of a function that takes any number of arguments and returns an object is written
with the function's whole type, where the object is to be made included
(`FString::PrintfImpl`).

`__builtin_FILE()` and `__builtin_LINE()` are the file's name and the line where the call
is written. In what a macro expands to, that is where the use of the macro ends, as with
`__LINE__`. Unreal's `ensureMsgf` records them. `__builtin_assume(x)` is nothing.

A static local variable of a lambda is one for the program where other object files may define the function
the lambda is in, and a generic lambda has one for each call's types. In any other function it is the module's own. A cast of an object to a number or a pointer calls its
conversion function, an explicit one too.

A member function that is not a template may have a requires-clause of its own, which
asks about its class's arguments ("void ResizeAllocation(...) requires
(!TAllocatorTraits<SecondaryAllocator>::SupportsElementAlignment)"): where it fails, the
function is not a candidate (`trailing_clause_holds`).

A reference parameter given something that is neither an object of its class nor of a class
derived from it refers to a temporary made from the argument (`converted_for_reference`), by
the constructor semantic analysis chooses or by the argument's own conversion function
(`class_conversion_to`): a string where a "const FString&" is taken, a `TPair` where a
"const TPairInitializer&" is. Of the copy and the move constructor, both reached through one
conversion, the move constructor is the better (`compare_conv`).

An array variable of a namespace or a class is named as clang names it, as a pointer to its
element would be ("?EmptyHash@FHashTable@@2PAIA"), and is defined here if it is of whole
numbers or pointers with no initializer or a list of constants (`emit_array_variable`).

A reference to an array of more qualified elements, "const T (&)[N]", binds to an array of T,
and T and N are deduced from it. In a constant expression, `sizeof` of a call takes arguments
that are variables' names, and a parameter may be named in its function's own return type
("auto f(T& t) -> char(&)[sizeof(t) / sizeof(t[0]) + 1]", which is `UE_ARRAY_COUNT`).

"pattern..." in a list of initializers for an array is an element for each element of the
template parameter packs it names (`array_from_initializer` for the bound, `array_into` for
the values). A comma whose operands are objects is the built-in one where the program
declares no "operator," at all (`declares_comma_operator`).

A function declared to return `auto` or `decltype(auto)`, with no type after "->", returns
what its body returns first (`deduced_return`, asked for when the function's type is read:
`read_decl_type`), as `auto` has it (an array is a pointer, a reference what it refers to,
qualifiers go) or as `decltype` has it (a reference for an lvalue). It is worked out once,
and is not known while it is being worked out, so a function that calls itself before its
first return is not followed. A member function's body is typed with its class's "this"
even then: whether it is a const one is read from what stands after its parameters
(`typer_begin`).

A template type parameter written with a concept, "template <CChar C>", is checked once the
argument is deduced (`param_constraint_holds`): the concept with the argument first, then
the arguments written for it.

`decltype(n)` of a variable declared `auto` is the type its initializer gives it. What a
function's body declares is read in the function's own instance, which for a member template
of a class template is inside the class's (`owner_inst`): "using N = decltype(n);" there.

"const T" takes an array of const elements, and T is then the array of elements without it
(`deduce_type`), which is how `std::remove_cv_t` works on an array. An array type that is a
template argument is written "$$BY", its bounds, and its element, as clang writes it. "+a" of
an array is its first element's address. A constant variable template's specialization whose
value is known where it is named is that value.

A variable declared `decltype(auto)` has its initializer's type as decltype has it
(`decltype_auto_variable`): a reference for an lvalue, "decltype(auto) r = (a.m);", the
declared type of a variable named alone, the type itself for a value. `TTuple`'s `Get<I>()`
is written with one. A member function for lvalues or for rvalues only, "f() &" and "f() &&",
is named as clang names it (G and H before its qualifiers).

The built-in "a <=> b" of two whole numbers or of two pointers is a `std::strong_ordering`,
the class the standard library declares (found by its name in namespace std): one signed
byte, -1, 0 or 1, made where the expression's value is wanted. Of floating numbers it is a
`std::partial_ordering`.

"explicit(condition)" on a constructor: the parser keeps the condition, as it keeps a
requires-clause's expression, by the "explicit" token; whether the constructor is explicit is
asked in the instance, with a template's arguments deduced (`explicit_in`). The "explicit" is
looked for past a requires-clause that comes before it. `TNotNull`'s constructor from
anything its pointer can be made from is written so, and `FScopeLock` takes a `TNotNull`.

A class template's specialization is never deduced from an argument that is not an object of
a class, so "const TNotNull<U>&" given a pointer does not take the call (it used to leave the
call undecided). A template parameter pack's declaration is at the token after its name,
which `is_constrained_param` now allows for: a pack written with `typename...` was taken for
one written with a concept.

A class is given its copy and its move assignment beside any other operator= it declares, a
template or one that takes something else: an object of the class assigned to it uses those
(`assignment_members`). `TStringView` declares four such, and "View = OtherView" is the copy.

A plain class (nothing declared, nothing deleted, every member and base the same) is
constructible and assignable from itself, as the traits ask (`__is_constructible`,
`__is_assignable`): `std::swap` is constrained on them. A trait's operand written "A..."
inside the type's tokens is opened up as one written just after them is. "pattern..." in a
constructor's arguments is an argument for each element, and where one value is wanted
("m(args...)" for a number) it is the one element. In "A && B", B that is false decides it
where A is only not worked out, as it does where A is being worked out.

"TGuard guard(mutex);": a variable declared with a class template's name and no arguments has
them deduced from its initializer (`deduce_class_arguments`), and so does an expression that
makes an object of it, "TStringView(Range)" (as in MakeStringView's "-> decltype(TStringView(R))").
An argument that is already the template's specialization is a copy of it. Else the deduction
guides written for the template ("TStringView(R&&) -> TStringView<TElementType_T<R>>") are
tried as function templates: the class is what those that take the arguments agree on. Else
each constructor of the template that is not itself a template is tried, its parameter types
against the arguments; the class is the one the constructors that fit agree on. Which of two
guides is the better is not followed, nor are constructor templates.

Written template arguments for a parameter pack followed only by packs go to the first pack,
and the call deduces the rest ("template <class... Es, class... Ts> MakeTupleImpl(Ts&&...)"
called as "MakeTupleImpl<Ts...>(args...)").

"+lambda" of a lambda that captures nothing is a pointer to its function; of one that captures,
or may, it is no expression, so a template asking for it ("decltype(+std::declval<F>())" in
UE's TFuncPtrTypeIfPossible) does not take the call, and TFunction's constructor from a
lambda is chosen.

"Base::operator=(x)" of a base that declares no assignment is the copy assignment it is given:
*this's part of that class copied from x (FVector_NetQuantize's constructor).

A function template's instance whose result its body says ("decltype(auto)"), where the body
is not typed, takes the call with its parameters, and is ordered against the other candidates
by them: the variadic Concatenate of UE's transforms loses to the two-argument ones. (Not for
a member function, whose overloads by "this" are not judged without their results, nor for
one whose type as written is not a function's.)

An array whose bound its initializer gives counts "T(x)" as one element and "T(xs)..." as one
for each element of the template parameter packs the pattern names, a function parameter
pack's through its type ("const FStringView Paths[] = { FStringView(InPaths)... }").

"this->_Base::f(x)": a member named with a qualifier after "->" or "." is the one the class the
qualifier names has (a single name the parser does not look up there is a type of the
object's class), and a virtual one is called directly.

A plain class assigned from an object of a class derived from it copies that object's part of
the class ("Location = Item.Location", a Chaos::TVector into its base FVector).

A decltype anywhere in a trailing return type is typed as one right after the arrow is
("-> TFuture<decltype(Forward<C>(Callable)())>", AsyncPool). A lambda that returns
"const auto&", "auto&", "auto&&" or "auto*" returns what its body does, as a variable declared
so would be.

A member function of a class inside a class template's instance ("TGraphTask<T>::FConstructor::
CGetTaskFlagsProvider::Requires") has its trailing decltype typed with "this" in that
instance, so TModels_V answers for such a concept.

"new T" of a class with an operator new of its own (or a base's) calls it with the size
(semantic analysis notes which for the node); "delete p" of one with its own operator delete,
not through a table, calls the class's "??_G" deleter, which ends the object and calls it.

A thread_local local variable whose first value is a constant is a static local variable
defined "thread_local global", named as clang names it, and each use reaches it through
"llvm.threadlocal.address" for the thread. One made the first time through has a bit in its
function's thread_local guard word ("??__J?1??g@@YAHXZ@51" for an inline function, as clang
names it; one bit for each such variable, in the order they are made): no other thread can be
making this thread's, so the bit is tested and set without the runtime's guard functions. One
with a destructor is ended by a function of its own ("static.end.N") that __tlregdtor makes
the thread's end call.

A goto back to a label in a statement that has ended (the linear allocators' Malloc jumps back
into "if (Header == nullptr) { AllocateNewBlock: ... }") is taken where nothing declared in
the statements the label is in, below the ones both are in, was alive at the label: each
label keeps the statements it is in and how many objects were alive where each began.

"__builtin_ia32_pmuludq128" and "pmuldq128" (_mm_mul_epu32, _mm_mul_epi32) multiply the low
32 bits of each 64-bit half, unsigned or signed, as clang writes them: masked or shifted in
"<2 x i64>", then given back as the first argument's type.

A pointer of a namespace or a static member that holds an address ("const TCHAR*
FKey::SyntheticCharPrefix = TEXT("...")") is written as a constant where it is one, through
the same constant images as UHT's tables, and made when the program starts where it is not; so
is an array whose elements are not all numbers, null or variables' addresses (string literals,
floating numbers, objects: "const char* Names[] = {...}", "static const float Mono[] = {...}"),
and one of floating numbers or objects with no initializer is zero bytes (where its objects
have constructors of their own, each is made by its default constructor when the program starts). An array of
characters from a string literal ("constexpr TCHAR TArrayPrefix[] = TEXT("TArray<")") is its
characters. An array is const, and of its translation unit alone, where its elements are const.
A const pointer that is not constexpr and has no name of its own in the module, whose
initializer is plainly a string literal or an address, is that initializer where it is read. A
local of a lambda in a variable's initializer types its decltype where that initializer is
(UE_LOGF's static record in a console command's lambda).

An operator== declared "= default" ("bool operator==(const X&) const = default;", or a friend
taking two) is generated where it is used: the bases, then the members, compared in order, each
class by the operator== chosen for it, an array element by element, a number or pointer by its
value (a bit-field by its bits alone), and false at the first that differs. A copy or move assignment declared "= default" and
called by its name ("a.operator=(MoveTemp(b))") assigns the bases and members as an implicit
one does. A call that leaves arguments to their defaults finds them in any declaration of the
function, as where a header's declaration gives them and the call finds the definition.

An array of pointers of a namespace or a static member is given its elements as constants
where each is a variable's address, through casts that keep it ("(const FPropertyParamsBase*)
&NewProp_X" in UHT's PropPointers tables). A static member's definition outside its class
whose class needs making is made when the program starts, as a namespace variable is.

A concept whose Requires ends in a pack ("template <typename T, typename...>") is given the
pack empty. "_mm_prefetch" is LLVM's prefetch. A reference bound to an object of another class
whose conversion function returns a reference to one of its class ("TRetainedRef<const
FName>") is what the conversion returns; an object made from one is a copy of that. A union
with no copy of its own is copied as bytes, and an array of objects with copies of their own
element by element. A union's ".m = value" makes that member. "extern T x;" in a function is
the variable of that name of the namespace around it. "(*(void(**)(void*))p)(p)" calls the
function pointer "*" reaches, where "*" of a pointer to a function is dropped.

An aggregate's bases are made first from a list in braces, each from one initializer: a list
or an object of its class ("{ { base's members }, members }", UHT's FFunctionParams); a base
written without its braces takes as many initializers as it needs. An array of pointers to functions is given its
elements as constants, each a function of a namespace by its name or "&name" where only one
goes by it (UHT's DependentSingletons). A union's member with an initializer of its own is
made with it where nothing else is written, and a union given one member holds only that one.

A lambda whose last parameter is a pack of auto ("auto&&... Values") takes the arguments left
from there, each deduced as one parameter so declared would be: the typer binds the elements'
types for the call (Typer::auto_pack, in Sema::type_lists), "Values..." expands over them and
"sizeof...(Values)" counts them. Its function has a parameter for each element, with slots
as a function template's parameter pack has. (RDG_EVENT_SCOPE's breadcrumb lambdas need more:
such lambdas nested in one another, std::tuple's deduction guides, a static local of a class
template made from "decltype(Values)...".)

A requires-expression in a constexpr function's body is judged as that body's typer judges it
when the function is run for a call, its own parameters in scope ("if constexpr (requires(F*&
p) { p = &Name<T>; })", how UScriptStruct's fake tables learn which functions a struct has).
"&f<A>" is ill-formed where no template of that name takes the arguments, its constraints not
holding. A requires-clause written "requires requires(T x) { ... }" is found past its braces
(it was taken for none, so a constrained overload was chosen where it should not have been).
A static_cast to a type the value converts to implicitly is well-formed.

A template argument may be the address of a function template's instance, "&f<A>", or a
constant holding one ("Ptr<T, Flag>::Value"); "decltype(V)" of a value parameter is the type
of its own value, each element of "decltype(Funcs)..." its own. A constexpr static member of a
class template that is a pointer is computed from its initializer in its instance. A variable
template's specialization that is an object not zero is made when the program starts by a
function its comdat keeps, defined with the function that first names it; one that cannot be
made fails that function.

std::is_convertible to a class is judged as an argument given to a parameter of the class is:
its converting constructors and the source's conversion functions, "no" where none takes it.
"TStringView(x)" is ill-formed where no deduction guide and no constructor deduces all of the
class template's parameters (MakeStringView of an FName), which a trailing decltype asks.

A lambda in the initializer of a variable of a namespace is named "<lambda_N>", N counted in
that initializer, then the variable's name and where it is. Where the variable is not inline, the
name also has the main file's mark, the "?A0x..." of an unnamed namespace, so that two files'
lambdas of one name stay apart in the program. A class or an enumeration with no name in a
namespace has the mark too, and so does a static function or variable in a template's arguments. A
closure holding objects with constructors or destructors is passed by value as such a class
is: by the address of the caller's copy, which the callee ends.

A lambda written "[]" converts to a pointer to a function ("+lambda", "static_cast<F*>(lambda)",
"F* p = lambda", passed or returned where a pointer is wanted): "lambda.N.invoke", a function
of the lambda's own type that calls the lambda's function with no closure, as clang's __invoke
does. A constexpr number of the enclosing function named in such a lambda is its value, not a
capture.

An array of objects with destructors, a local or a member, is ended element by element, last
first (in a loop past four); a member array of objects with constructors is made element by
element by a class's implicit constructor (it was left unmade). "new" and "delete" of a type
aligned more than 16 call the forms told the alignment ("std::align_val_t"). "__func__",
"__FUNCTION__" and "L__FUNCTION__" are strings of the function's name ("operator()" in a
lambda), and "__FUNCSIG__" and "__FUNCDNAME__" of its signature and mangled name. All but
"__func__" and "L__FUNCTION__" also join to the string literals beside them
('L"" __FUNCTION__'). A reference of a namespace bound to an object of the module made when
the program starts holds its address. A function declared in a block is the namespace's, called and
named as that one.

A constexpr object or array that is a static member or a variable of a namespace is the
variable itself when it is named: made when the program starts (a static member's inline,
kept once by its comdat), so its address is the variable's. (It was computed into a temporary
where it was named, which gave UHT's ClassParams the address of a temporary for
StaticCppClassTypeInfo.) __is_abstract is answered through the bases' pure functions: a table
of the class with a slot left pure.

A pointer to a data member of a class with no virtual base is the member's offset, a 32-bit
number (null is -1, as Microsoft's ABI has it): "&C::m" is that number, "o.*m" and "p->*m"
the member at it in the part of the object of the class it names, "m == nullptr" compares
with -1. As a template argument it is written "$0" and the offset, as clang writes it
("TObjectPtrLinkedListIteratorBase<UStruct, &UStruct::SuperStruct, true>"); a function's
address is taken for a parameter that is a pointer to a function, not only for "auto".

"new T" of a class with its own operator new uses the memory that one returns (it called the
global operator new as well, and made the object there); for a type aligned more than 16, the
class's form told the alignment where it declares one. A range-based for's variable of a class
made from elements of another is made from each by the constructor chosen for it
("for (FMemberUnpacked Member : Word.Members)"). A member function of a class declared in a
function template's body is typed in that function's instance, where its class is laid out.

A GNU asm statement is LLVM's inline assembly with the same text ("%0" written "$0"): an
output "=r" (one, "+r" also read through a tied input), inputs "r" (what may be a register or
memory is given in a register), "x" for SSE, and the clobbers. An abbreviated function
template, "void f(auto x)", has a template type parameter for each "auto", which the parser
invents after those written and the "auto" token names; "auto... xs" is a pack of them.

"using TBase<Ts, Is>::f...;" in a class makes each base's functions of that name candidates,
and "using TBase<int, 1>::f;" the named base's (the first base with the name was taken). In a
lambda with "auto" parameters, a type that names them ("decltype(Values)...", a local's, a
static local's, one written in an expression) is read with this call's types: they are put
on Sema::pack_subs as a template's arguments are, the pack as a pack. A deduction guide whose
arguments do not convert to its parameters does not take them (std::tuple's guide that starts
with allocator_arg_t), and is_constructible of a reference from one argument is whether it
binds. Where one class template is a base twice, "B<int, 0>, B<int, 1>", a cast to the second
and the "this" of its functions are its part of the object (both were the first's).

A braced list of several class objects does not convert to a class whose only constructor
that could take them is one of std::initializer_list<E> when the first does not convert to E:
"FString::Format(Fmt, {A, B})" takes the ordered arguments, not the TMap of pairs. Where two
function templates are otherwise equal, the one whose parameters do not end in a pack is
better ("f(T)" over "f(T, Ts...)" for one argument). "new L(l)" and "new (Buf) L(l)" of a
lambda's type copy the closure into what new gives.

"for (x : {a, b})" goes over an array of the first element's type, made for the loop (as
std::initializer_list's would be), when every element has that type. A class with neither a
member begin nor a member end is gone over by the begin and end its namespaces and friends
have (Unreal's TFieldRange and TDoubleLinkedList). A template parameter that stands for a
data member, passed on to another template ("using It = Base<E, Next, false>"), is that
member. "extern int G;" in a function, of a variable declared nowhere else, is the
namespace's G. With no class operand, the built-in operator is chosen over an operator
function that takes no operand exactly or by a promotion ("8 * E" against operator*(float,
const FTimespan&)). An explicit instantiation, "template class X<int>;" or "extern template",
names X<int> and specializes nothing; clang spells X<int> as one declared extern writes it.
An enum declared in a function is mangled as a class there is, after "W4".

A braced list given to a function template's parameter that is not a std::initializer_list
or an array deduces nothing; where no other parameter depends on the template's and one of
them has no default, the template is no candidate (TPagedArray's Append of a container, or of
another TPagedArray, given "{0, 1}"). Nor is one whose "const T*" is given a null pointer. A
std::initializer_list parameter is made from the braces as a constructor's is ("{}" an empty
one). Between functions that take lists, a list converts as well as the worst of its elements
does, and one that certainly narrows makes no call. A conversion by a constructor is one where some constructor takes the argument, though
others might too: that would be ambiguous, which ranks the same. is_constructible of a
scalar from a class is yes where a conversion function converts implicitly. A deleted
conversion function, or one a using-declaration names (found in the base), is not the one a
class converts to a number by. Of several conversion functions the one that binds the object best
is called ("operator T() &&" for a temporary), then the one whose result converts best, then one
that is not a template.

A lambda's parameters with defaults may be left out of a call, which then passes the
defaults written in the lambda. "T{{a, b}}" for a class with a constructor from a
std::initializer_list<E> is that constructor given one E made from {a, b}. A using-directive
in a function makes the namespace's names as if declared in the namespace around it: a member
function's class members are found first ("BulkData" the member, not namespace UE::BulkData).

A static local array of objects that need no ending is made the first time through, element
by element, as a local one is. A union's member that is an object with an initializer is
made by its constructor ("FSchemaView InnerSchema{NoInit};"). A constexpr call given a pointer
to member ("P{}", "&S::m") deduces the template's arguments from its type (Unreal's
TIsMemberPointerToFunction, in Projection), and may compare it or return it.
is_constructible of a class with no arguments is yes where it declares a default
constructor ("T() = default;") that is not deleted. "decltype(x)(v)" in an expression keeps
its operand, which a local or a member names.

"return (T(a));" and "T x = (T(a));" make the object as without the parentheses. A class
with several bases inherits the constructors of each one a using-declaration names
("using TSlotBase<SlotType>::TSlotBase;" in TWidgetSlotWithAttributeSupport); the other bases
are made as with nothing written.

A constructor declared "= default" makes the members from their initializers read as its
own would be, in the class template's instance ("T DefaultValue = T();"). is_constructible
of a class with no arguments, where it declares constructors but no default one, is yes when
one is chosen for no arguments (a template's, "template <class... A> explicit
TUniqueObj(A&&...)").

A call through a using-declaration in a namespace ("std::memset" where <cstring> has "using
::memset;") is of the functions it names. A pointer converted to "const void*" from a
pointer to what is not const is worse than to "void*". A braced list given to a function
template whose parameters are all written ("MakeMemoryView<uint8>({1, 2})") does not stop the
call: nothing is to be deduced. The dump writes a lambda's call with as many parameters as
the call gives, as clang's does.

A function defined with "..." starts its list with llvm.va_start: "__va_start(&ap, last)"
(MSVC's va_start, though a header declares it) and "__builtin_va_start(ap, last)", and ends
it with "__builtin_va_end(ap)" (FCString::SnprintfImpl). A constant may read a static data
member or an enumerator through an object, "LogTemp.CompileTimeVerbosity" in UE_LOGFMT. A
fold from the right, "(Counts + ...)", is generated where every element is a whole number of
one type and the operator groups either way.

Nothing converts to a class that is declared and not defined (and not a template's): its
constructors are not known, and there are none to convert by (FCbWriter's "operator<<(const
FCbAttachment&)" beside a string view). A constructor template whose first parameter names
none of the template's parameters does not convert an argument that does not convert to that
parameter without a constructor. A static local array of objects that need ending is ended
when the program is, element by element from the last.

"Array = {1, 2, 3}" is the class's own operator= that the list is an argument for
("operator=(std::initializer_list<T>)"); a base's is hidden by the one the class is given, so
that one is taken where the class declares none. A lambda with template parameters of its
own, "[this]<typename P>(P* p)", is called as one with "auto" parameters is: each parameter
whose type is such a name alone (with const, "*", "&" or "&&") takes the argument's type. A
lambda given more or fewer arguments than it takes is no call where a requirement asks.

"auto Args = {a, b...};" is a std::initializer_list of the first element's type (a pack's
first element's), made as a parameter of that type is from braces. A function may have 1,024
temporary slots (it was 256: the property path test has more).

An array of objects copied element by element may be of any length (a loop past eight) and
of arrays ("TWeakPtr<T> Cached[3][2]", all the elements one after another). A class
template given to a template template parameter is named as its class would be, with no
arguments ("UTLinkedListIterator@@"). A lambda in the initializer of a variable declared
static is named after the variable as one of a variable not static is; what its closure is
an argument of is then this object file's alone (internal), as another file may have a
variable of that name. So is what a template makes of a static function or variable, of its
address, of an object that holds that address, or of an enumeration with no name (`own_file_arg`):
with `static int f()` in two files, each has a `call<f>` of its own. And so is what a template makes of a
lambda, or of a class, written in a function or a variable of a namespace that is not inline: no other file
defines that, so the template's function can be copied into its only caller whatever its size (clang has it so too).

A bit-field is read from as few bytes as hold it, and written with all those of its declared type (`find_unit`
in `ir_emit.cpp`), which hold nothing but bit-fields. Fields written one after another then join into one
number, and who reads the whole object next finds it in one piece: a processor waits when a word is read whose
bytes were just written one by one. Not in a packed class, where those bytes may begin anywhere.
A volatile one is read a whole unit at a time too, and each access is volatile, as clang has it.

A volatile object is read where its value is not used as well, `*p;` and `(void)*p;` (`ignored`): a device's
register may be read for what the reading does. [expr.context]/2 has the forms (`read_when_ignored`); an
assignment or an increment is not read again.

A function used as a value is its address also where it is reached through a reference,
"Forward<FunctorType>(InFunc)" with FunctorType a reference to a function (a TFunction made
from a function). "a[x]" of a class whose operator[] overloads differ only in the kind of
reference they take, and return the same type, is resolved to say which one is called.

A lambda converts to a class only by a constructor that takes a pointer or a bool, or one
whose parameter is deduced: never to a nullptr_t, and never by its own conversion function to
make a constructor's argument, so a call given a lambda between `TUniqueFunction<void()>` and
`TUniqueFunction<void(A, B)>` is decided by which one's constructor template accepts it. An
argument "{}" given to a number, a pointer or an enum is that type's zero, no conversion at
all ("LockWrite({})" between `FChaosScene*` and a TArrayView), also where the parameter is a
reference to const. A pointer to a data member that is zero-initialized ("int S::* m{}", a
member "m()") is -1, its null, and is null as a condition when it is -1.

"__FUNCTION__" in a lambda is as clang-cl has it: the function the lambdas are in, with its
parameters' types as they are written, then "::(anonymous class)::operator()" for each lambda,
with the parameters of each but the innermost:
"N::f(int, float)::(anonymous class)::operator()". "sizeof" of an expression in a lambda takes
its type as it is typed there.

A call given the name of several functions of a namespace, "CreateStatic(&DumpSchemaStats)",
tries each function in turn, as a pointer to it: the one whose pointer is exactly what the
function chosen takes is the argument ([over.over]), noted for the name so that its address
is generated. A const floating variable that is not constexpr, whose initializer is literals
and arithmetic, "static const float DPI = 96.0f;", has its initializer computed where it is
used, as a constexpr one's is (the evaluator does not follow floating numbers). A template
parameter is found before a member of the same name of a base that depends on the template's
parameters, as [temp.local] has it: "IndexSize" in "template <int IndexSize> class
TBufferArchive : public TMemoryWriter<IndexSize>, ...", whose first base has a member
IndexSize.

A lambda written inside one with "auto" parameters keeps the types those had where it was
typed (`Sema::closure_binds`, keyed by its node and instance); wherever its class is called,
its body is typed with them (`closure_site`). Where it was typed with two different sets, it
is followed only if it names nothing whose type they make (`names_generic`). A closure that
captures a copy of another closure that holds objects copies it as that one's captures are
copied, and ends it with itself.

A class declared `__declspec(dllexport)` exports the special members the program does not
write, as clang-cl does (`emit_exported_specials`): the default, copy and move constructors and
the destructor where they are not trivial, and the copy and move assignments whatever they are
(another library may take their address), each that the class declares implicitly
([class.copy.ctor] and the rest) or "= default", and that is not deleted, by the rules for an
implicit one (a member that is a reference or const, or whose own is deleted; a copy beside a
declared move). Each object file whose translation unit defines the class defines them,
`weak_odr` in a comdat. A base that is a class template's specialization is exported with the
class, as MSVC does. Their names are `sema_mangle_special`'s. On the 72 compiles they are the
same 346 as clang's, with none more.

The module carries CodeView debug information, as clang-cl's /Z7 does (IrOptions'
default; `jcc-frontend --ir --no-debug-info` leaves it out, and the IR cases are recorded
without it, since it names the folder a case was in): the compile unit and its files, the
"CodeView" and "CodeViewGHash" module flags (so LLVM writes .debug$S, .debug$T and
.debug$H), and for each function written from source a DISubprogram (its own name in the
scope of its namespaces and classes, its mangled name, its type, its file and line), each of
its instructions the line of the statement it comes from (one a macro's body has is on the
line the macro is used on: the preprocessor keeps which call each run of such tokens is from,
`Pp::calls`; what ends with a block, its destructors, is on the line of its "}"), and its parameters, "this" and local variables
(a DILocalVariable for each one's slot, declared by llvm.dbg.declare; a parameter passed by
address through DW_OP_deref).

The types are described as clang-cl's -fstandalone-debug has them (`DebugTypes`): numbers,
pointers, references, qualifiers, arrays, vectors, pointers to members, function types (a
member function's with "this"), typedefs, enums with their enumerators, and classes: in
full where the program has the class complete (one that is no template's, or an instance
that was made), with its bases, the pointer to its table of virtual functions, its members
(bit-fields and static ones too) and the declarations of its functions, each named by the
Microsoft ABI's name for its type (".?AUS@N@@") so that CodeView makes one record of it; and
declared where it is not complete. A class or an enum is described once it is named, from a
list, so that describing one does not recurse into all the others. A class template's
instance is named by the template's class, never by the pattern it was made from (else it
was described again, without its arguments, once for each). A function declared
[[gnu::nodebug]], as Unreal's UE_REWRITE functions are, has no description and is left out
of its class's, as clang leaves it out. A member's declaration has no file or line, which
CodeView keeps for neither. Each class's "this" type and each function type is one node. On
PhysScene_Chaos.cpp, compiled as the harness compiles our modules (-O2), the module is 66 MB
of text (166 MB before those), LLVM takes 4.8 s on it (7.5 s), and the sections come to
.debug$T 18.6 MB, .debug$H 2.6 MB and .debug$S 1.9 MB, against clang-cl's 24.7 MB, 3.3 MB
and 3.6 MB (clang-cl describes more classes: those its globals and inlined functions' locals
name). Writing all 72 modules takes 51 s with debug information and 32 s without.

A class's name is written as clang-cl writes it (`sema_print_debug_name`), because a debugger's
natvis file finds the view of a type by that name: every argument of a template, the default
ones too, "," with no space between them, a constant as a number (`TSharedPtr<Foo,1>`, not
`ESPMode::ThreadSafe`). The views also use what is in a class, so its typedefs, classes and
enums are among its elements (`(ElementType*)Data`), and a constant static member has its value
(`extraData`), which our backend writes as an S_CONSTANT record. Not yet: lines for the
expressions within a statement, and constants of a namespace that have no storage ("constexpr
int Limit = 100;" whose address nobody takes).

Each variable the module defines is described too (a DIGlobalVariable attached to it, in the
compile unit's list): those of namespaces, static members, static locals in their function's
scope, and constants whose address is taken. `debug_global_of` finds the declaration of each
definition by its mangled name, in the table of names the module uses.

A lambda's class and function are described as clang-cl's are named: "Actor::heal::<lambda_1>",
numbered within the function around it, and "Actor::heal::<lambda_1>::operator()". The class has
the captures as members, `this` as `__this`. In its function each capture is a variable that is reached through
the address in its slot, and with a captured `this` the function is described as a member of the class
around it, so that a debugger finds that class's members by their own names.

"#pragma clang optimize off" and `#pragma optimize("", off)`, which are Unreal's
UE_DISABLE_OPTIMIZATION, put `noinline optnone` on the functions defined after them (`parse_optimize_off_at`), those of
templates and lambdas too, until they are turned on again. A `__forceinline` function stays that, as with clang, and
other letters than "" are passed over. `[[clang::optnone]]` does it for one function.

While a function is generated its text holds a line ";dbgfn <index>" before its
definition, "  ;loc <line>" lines where the line changes and "  ;var <index>" after each
variable's slot; `debug_finish` turns those into "!dbg" attachments, declarations and the
metadata once the module is done.

An inline constant of a namespace ("inline constexpr VectorRegister4Float FloatOne = ...;",
"inline const TCHAR* const COLOR_RED = ...") whose value is not computed here is the object
file's own copy, made by a function of its own that llvm.global_ctors runs with no comdat
key: LLVM's GlobalOpt then runs that function while compiling and makes the variable a
constant, as clang makes it in the first place, which it may not do to a variable the
program shares. Every object file that uses the constant has its own, so that links;
gen_ir_cases.py allows it. MallocTBB.cpp's object went from 125 functions to 11 (clang-cl's
has 7; the other 4 are inline members of dllexport classes).

A trailing "-> decltype(...)" is typed for a function in no template too, and one that names a
member or a parameter alone is its declared type. Its operand holds for a number made from a
number ("int32(0)") and for a class whose arguments its guides deduce.

Member function templates of a class template's instance are ordered like any others where
two of one class are both viable: `TStringView::Equals` is three templates told apart by
their concepts and by which is the more specialized. A function a using-declaration brings
from a base is hidden by one the class declares with the same parameters
(`FMicrosoftPlatformString::Strncmp` beside `using FGenericPlatformString::Strncmp`).

A conversion function template, "template <class K, class V> operator TPair<K, V>() const",
converts to the class wanted if its arguments are deduced from that (`deduce_conversion`);
the generator calls that instance. `TPairInitializer` is made into a `TPair` this way by
every `TMap::Add`.

A constraint on a pack: "template <C... T>" is the concept asked of each element; a fold over
packs that are all known and are not of one length is a substitution failure, not something
undecided. A class template's specialization is not deduced from an object of a class that
neither is one of that template nor has one among its bases, and what a pointer points to is
not deduced from an object or a number (a null pointer is any pointer).

"Base<Ts, Is>(args)...": a constructor's initializer that is one for each element of the
packs it names goes to the bases of that name in their order, each typed and generated with
the packs standing for that element (`body_initializer_packs`). `TTuple`'s elements are such
bases. A reference or a pointer to a base finds the base that is that very instance where
several bases are instances of one template. Where the packs have no elements (a delegate with no
parameters: `TDelegateWrapperParms<void(), TIntegerSequence<uint32>>`) the initializer makes
nothing and names nothing.

"C<int>" as an expression is a bool, the concept's value. "object.f()" in a constant
expression, where f is a constexpr member function that reads nothing of the object, is
evaluated without the object: `UE_LOG` asks a log category's compile-time verbosity so, in an
"if constexpr". "x.f()" where x is an array has no member, which a requires-expression is
told. An initializer for a member of an unnamed struct is found by the member's name also
where the parser found something else of that name outside the class.

"abc"_x, a string literal with a suffix of the program's own, is a call of the literal
operator semantic analysis chose (`body_literal_operator`), given the characters and how many
they are. Unreal's `TEXTVIEW` and `ANSITEXTVIEW` are written so. A literal operator is named
"?__K" and its suffix, as clang names it.

A function's name as a value is its address: "f" and "&f", for a function of a namespace
where one function goes by the name. A function only this module can define is generated
when it is named so, as when it is called. "p(args)" and "(*p)(args)" where p is a pointer to
a function is a call of what the pointer holds, with the pointer's type saying how the
arguments and the result travel.

A function type as a template argument, "TFunctionRef<FString (double, double)>", is "$$A6"
and the function in a name. An unnamed enum goes by its typedef's name, "typedef enum { ... }
E;", as an unnamed struct does.

A base's initializer may name the base by a qualified name, "UE::Math::TVector<T>(args)":
the last of its names is the class's. A member function written in its class says for itself
whether it is static, where a static function of the same name is beside it
("static int Flags(int64)" and "int Flags() const"); one defined outside is static if a static
one in the class takes as many parameters.

`__is_trivially_constructible(T, const T&)` and `(T, T&&)` are true for a class whose copy and
move are the plain ones, which is what tells Unreal's containers to copy elements with memcpy.

A lambda's class is named, where a template is given it: "V<lambda_N>@?0??f@@YAHXZ@", the
lambda inside the function its expression is written in (`Sema::lambda_functions` keeps
that), N counting that function's lambdas in the order they are written, from 1. clang numbers
the lambdas of a function that is not inline through the whole file instead; such a name is
one object file's own, so the two need not agree. The lambda's function itself stays a
function of the module with no name others see ("lambda.N"), called by whatever instance was
given the closure.

A lambda with "auto" parameters is a function for each call's argument types
(`body_closure_function`): each parameter is deduced as a template's parameter of the same
form is ("auto", "const auto&", "auto&&", "auto*"), and the body is typed where the lambda is
written with those parameters bound (`Typer::auto_params`). What is kept for a node of that
body is kept apart by the call's types (`Typer::variant`). The generator makes each such
function the first time it is called with those types, which may be from another function:
`body_closure_begin` gives the typer of where it is written. A lambda written inside one
with "auto" parameters is one for each of the outer call's types.

A static member named in a template's instance: of a class that is not a template, the
variable it always is; of a class template's instance, its initializer's value there if it is
a constant, else (declared with no value and defined by no template here) the variable some
object file defines for that specialization, by its name.

`std::is_invocable_v<F, Args...>` and `std::is_invocable_r_v<R, F, Args...>` are worked out
through the standard library's own templates, as any others are. What they ask is whether a call
is well-formed: of a function, a pointer or reference to one, a lambda's object, or an object of
a class with operator(). `TFunctionRef`'s constructor is constrained on it.

"auto f(F&& f, A&&... a) -> decltype(((F&&)f)((A&&)a...))", which is Unreal's `Invoke`: in a
function's own declaration, where its type is not made yet, a parameter pack's element is of
the type the parameter is declared as with the pack's name standing for the element, and
how many elements there are is what the template's packs say. `expr_valid` judges
"pattern..." element by element, and a call of what is not a name ("((F&&)f)(args)").

A static member function's name as a value is its address, in the instance it is a member in
("&TFunctionRefCaller<F, R, P...>::Call"). A reference to a function is bound to the
function's address, and a call through one, or through "*p" where p points to a function, is
a call of that address.

"a.operator bool()", a conversion function called by its name: the one of the object's
class, or of a base, that converts to the type written. "A<T>::template f<U>()": the name
after the word "template" is looked up in what the qualifier names, as any qualified name is.

A constant function may have a switch: the statements of its body from the label whose value
is the condition's, or from "default", to a break. `ChaosPropertyToFlag` is written so, and
a static member of each property's class is its value.

A template is ruled out, not left undecided, where the kind of the argument says its
parameter cannot be deduced: an array "T (&)[N]" given what is not an array, and a pointer
to a class template's specialization given a pointer to a number or to a class that neither
is one of that template nor has one among its bases.

An object where a number or a pointer is wanted is made one by a conversion function chosen
in one place (`scalar_conversion`). Where the class's functions convert to several types, a
condition takes the one to bool, which is what a condition wants and so the better of any
two; a function that is not const is none of a const object's; an explicit one, template or
not, is no part of an implicit conversion. `TObjectPtr` has four ("explicit operator bool",
"operator T*", "explicit operator T*&" and a template "explicit operator U*"), and
"if (Ptr)", "Ptr ? a : b" and "return Ptr;" are each decided by these.

`std::common_type_t<A, B>` is worked out through the standard library's own templates, so a
specialization of `std::common_type` (`std::pair`'s, `std::tuple`'s or a program's own) counts.
Without one it is the type of "false ? a : b" for values of the two, decayed. The conditional
operator has the
composite pointer type for pointers to different types: the one type with the qualifiers of
both, void if one points to void, or the base if one's class is the other's base.

What a using-declaration in a namespace names is found as it would be there: "using
::operator==;" does not make the operator== that classes declare only as friends candidates
for every comparison in that namespace. A name the parser found through a using-directive
inside a function ("using namespace UE::CoreUObject::Private;" in a function's body) is a
candidate where the namespaces around the function and the arguments' declare none.

A static local array of plain elements whose values are not known while compiling is zeros
that are filled the first time through, behind the guard, as a local array is filled from
its list: "static constexpr void (*Destructors[])(void*) = { &TDestructorCaller<Ts>::Destruct... };"
in `TVariant`. Its name is an array's ("QB" and the element), and an element that is a const
pointer is written as one, in a static local's name and in a namespace's variable's.

"using N::f;" inside a function: the call's name is what the declaration names, and those
functions are candidates beside what lookup from the function finds (`Sema::lookup_also`).

An array or a pointer may be indexed by an enum: "[]" of those is built in whatever the index
is. A local constant of a function template is read in the function's instance
(`owner_inst`), so it can be a template argument there ("TStaticRasterizerState<FM_Solid,
CM_CW, DepthClipMode, bEnableMSAA>"). `__is_constructible(T, A, B, ...)` for a class and
several arguments is yes where one of its constructors is chosen for values of those types;
`TOptional::Emplace` is constrained on it.

A function template that returns "auto" or "decltype(auto)", declared first and defined
later: the definition is found by its parameters and by "const" after them, since the type
the two share is what is being worked out. In that working out a member function still has
its class, so a field named alone in what it returns has a type.

"const Hash h;" where Hash is a name for an array type: the elements are what is const, as
an array's written out are (`add_quals`). The type was an array that was itself const before,
which no "const T[N]" specialization matched and whose name was the plain array's.

"A<B<Ts...>>" is one argument of A: the "..." before a ">>" is B's argument's, and the
argument it is inside is not an expansion. Every `TIsContiguousContainer` asked of anything
was undecided where a header declares "TIsContiguousContainer<TFoo<Ts...>>".

An object of a plain class assigned something else its class can be made from ("Type = Name;")
is given a temporary of the class made from it.

Templates ruled out by what their parameters are written as (`certainly_differs`): a
specialization of the argument's own template whose arguments are written as what the
argument's certainly are not, "TArray<T*, A>&" given a TArray<FVector>, "TVector<double, d>&"
given a TVector<float, 3>. A conversion function template gives no "T&" only an lvalue binds
to unless it is written to return a reference, and none to a number if it is written to
convert to a class or a pointer: "Ar << Count" with every "FArchive& operator<<(FArchive&,
int64&)" a candidate is no longer undecided because the right operand has such a function.

A function declared only as a friend, in a class written inside a class template, is a
function of each instance, found through an argument of that class; and the instance of the
class template is among the classes such an argument is associated with.

"(T)x" and "static_cast<T>(x)" where T is a class make a temporary T from x, as "T(x)" does;
where an object of the class is being made from the cast, it is made from x directly.

"p->f(args)" where p is an object with operator->: the object f is called on is what the
operators lead to, so the function is chosen among overloads by the arguments and that
object ("ObjectPtr->IsChildOf(Class)").

A pointer converts to a pointer whose pointee differs only in qualifiers further in ("T**" to
"const T* const*"): each level may gain qualifiers, and every level above one that does, but
the first, must be const. `__is_convertible_to` of two pointer types is judged as an argument
given to a parameter is. A conversion function template written to convert to a class takes
no part where a number or a pointer is wanted of an object.

A temporary with a destructor made where it may not be evaluated (the right of "&&" and
"||", an arm of "?:") has a byte beside it that is 0 when the function starts and 1 once the
temporary is made; the end of the full expression destroys it only if the byte says so, and
puts the byte back. A reference is not bound to such a temporary.

A base's initializer names the base by any name that means its class there: a parameter of
the class's template ("Deleter()"), or an alias template with its arguments.

A static local reference is a pointer in the module, found the first time through behind the
guard a static local made at run time has. A constexpr pointer of a class or a namespace
("static constexpr const TCHAR* Name = TEXT("x");") is what its initializer computes, as a
constexpr number is.

A call may have 80 arguments. An operator new called with placement arguments takes the
defaults of the parameters left out, counted past the size it is given first.

A member's own initializer, for an object of a class template's instance made with no
constructor, is typed in that instance ("Index = kNull", a constant of the instance).

"p = f" and "T (*p)(A) = f" where several functions are f: the one whose type is what p
points to, also written "&f". Given to a parameter, or cast, it is not chosen yet.

"offsetof(T, m)" for a member named alone is where m would be in a T at address 0.

"A<T, Ts...>" is not deduced from an A with fewer arguments than are written before the pack
("A<>"), so the overload that takes "A<>" is chosen.

Inside a function "N::f" looks for N past a function of that name: a namespace may be named
as a member function of the class is ("DebugDraw::Shapes()" inside "DebugDraw()").

"T::x" where T is an enum here is one of its enumerators, or ill-formed: an enum has no
other member, whether or not it is defined yet ("T::StaticGetTypeLayout()" asked of an enum).

A function declared more than once with one type is one function, and its name has that
type; only functions of different types make its name one with no type of its own.

The evaluator of constants keeps an array of arrays from its braces as an array of pointers
to its rows, so "t[i][j]" reads through "t[i]". "sizeof(e)" where e is not one of the forms
it reads itself is typed as an expression of a function's body is ("sizeof(f((T*)nullptr))").

"const A<T, U>*" is deduced from a pointer to a class derived from an A, as "const A<T, U>&"
is from an object of one.

A lambda's closure given by value is passed as an object of its size is: in a register if
that is 1, 2, 4 or 8 bytes, else by the address of a copy. The size is the module's to know,
from where the lambda is written. When a function is given up, its lambdas' functions go with
it, and a closure of one that reached another function is not called there.

A range-based for's variable that is a number or a pointer, over elements that are objects,
is what the element's conversion function gives.

"m(T(a, b))" and "T x(T(a, b))" make the object as "T(a, b)" does, in place.

A pointer to a member function of a class with one line of bases is the function's address.
"&C::f" of a virtual f is the address of a small function, "??_9C@@$B" with f's place in the
table and "AA", that calls whatever the object's table has there; every object file that
needs it defines it. "(p->*m)(args)" and "(o.*m)(args)" call through the pointer, on the part
of the object that is the pointer's class. "p->*m" of a member function is typed only where
it is called, and is ill-formed anywhere else, so a template that asks for it as a value is
not chosen. In names such a type is "P8" the class, "E", how "this" is qualified, and the
function.

Pointers to members take the four forms of the Microsoft ABI, by the inheritance model of the
class, with clang-cl's sizes and layouts: single, multiple, virtual (a class with a virtual
base, found through the object's vbtable) and unspecified (a class that is only declared).
`__single_inheritance`, `__multiple_inheritance` and `__virtual_inheritance` after `struct`,
`class` or `union` set a class's model, and `#pragma pointers_to_members` sets it for the
classes declared after it. A member pointer of a virtual base works on a derived object.

A function that takes any number of arguments is defined with them; reading them is not
generated yet.

The result of "auto f(Ts... a)" is worked out from its body with the types of its parameters
at hand, though its own type is not made yet: a parameter pack's are found there. One body's
result may wait on another's 128 deep.

A class inherits its base's constructors through as many bases as say "using Base::Base;".
The object is made by the constructor in the base it comes from, and each class on the way
out is finished as a constructor of its own with nothing written would: its table of virtual
functions, then its members' own initializers.

"p->~T()" of a class with a virtual destructor calls the function in the table's destructor
slot, given 0 so that it frees nothing. "x.Base::~Base()" ends the part of x that is Base.

A conditional that is an lvalue, with an operand that is a constant here ("c ? x : kNone"),
keeps that operand's value in a temporary.

Template arguments written for a function template's last parameter, a pack, are all that
are left of those written: "f<A, Ts...>(args)". A qualified name with template arguments
that the parser found no declaration for is looked up in what qualifies it, which may be
known only in the instance: "Super::Super::template f<A>(x)".

"m(args...)" in a constructor, where the pack has nothing in this instance, is "m()".

The classes associated with an argument are followed 64 deep through template arguments
and bases (a tuple of a map of sets is past 16).

`__is_constructible(T, A)` of a class T is yes where one of T's constructors is chosen for a
value of A and T can be ended; `__is_convertible_to(A, T)` likewise with the constructors
that are not explicit. (That none is chosen is not told from there.)

A lambda that captures a copy of an object that is not plain bytes copies it as its class
does, and its closure is ended where the full expression it is written in ends, or, where a
variable is made of it, with the variable: the objects it holds are ended, last captured
first. A copy of such a closure copies each object it holds, and a move moves them, but a const
closure is copied where another would be moved. Assigning one is not generated yet.

A static local variable of a function other object files may define is named with the scope
it is declared in, numbered as clang's parser numbers them for Microsoft's names: the body
is 1; each block counts; an "if", a "while", a "for", a "switch" and a handler count; what an
"if", a "while" or a "do" governs counts, and a block so governed counts again as a block;
what a "for" or a "switch" governs counts only as a block.

"x = {a, b}" where x is an object makes a temporary of its class from the list and assigns it to x,
by the move assignment the class has or is given ("h = {}" of a class that holds a `TUniquePtr`).

An argument that is a list in braces, "f(x, {a, b})", has no type: it takes part in choosing
the function as something any class can be made of (and a number or a pointer only from one
initializer, which is not judged), and deduces nothing. Once a function is chosen the list
must make its parameter's class, by a constructor that is chosen or member by member.

A parameter pack that expands the class's own pack, "template <class D> static R f(const D&,
Ps... ps)", is in an instance of the class so many parameters, and the member template's
arguments are deduced with them in place.

decltype in a requires-clause before a function template's declaration is typed with the
template's arguments and without the function, whose type is not made yet; an operand that
is ill-formed there makes the clause false.

A function found twice for a call, by its declaration and by a later one seen among the
arguments' namespaces, is one candidate.

An assignment by an operator= declared "= default" copies the object as one with no
operator= declared is copied: base by base and member by member. One that moves calls, for
each member of a class, that class's own operator= that takes something about to end, if it
has one.

An object made or assigned by a move its class does not write (the one it is given, or one
declared "= default") is moved base by base and member by member: a member that is an object
by its class's own constructor or operator= that takes something about to end, if it has
one, else by its copy. (They were copied, which is wrong for a member that only moves: its
bytes were shared.) "return x;" where x is a variable or a parameter of the function, not
static and not an lvalue reference, makes the object returned from x as from something about to end;
the copy clang leaves out there altogether is not left out.

Such a member (a copy or move constructor, an assignment or a destructor that the class does not write) is written in place
where it takes three steps at most: a call, or bytes that are copied. One that takes more is a function (`given_member`), as all of them
are in clang: "??0X@@QEAA@AEBU0@@Z" and so on, defined in each file that uses it and one in the program, and exported with an exported class. The same
hundred lines at each use made some constructors several times as long as clang's. Neighbouring members that are only bytes are copied with one
memcpy, bit-fields among them, and not one by one (`copy_neighbours`). Whether such a function may throw is known from its members (`member_steps`).

A static local of a number that is const, "static const bool Verbose = false;", is a constant of the module, as one of a class or an array
is: what is read from it is known, and code it guards goes. (They were variables, and C code that logs that way kept all of it.)

A function with a body that only this module can define (inline, a template's instance) is
asked for wherever it is called; one that is called and was never asked for is reported as
not generated, so that nothing is missing when the program is linked.

A class declared in a function is named, as a type and as the scope of its members, by its
name, "?", a number, "?", and the function's whole name ("UA@?1??f@@YAHH@Z@"). Where other
object files may define the function too, the number is that of the scope the class is
declared in, as a static local's is; else it is which of the function's classes of that
name it is (clang counts those in the order it first names them, which may differ).

"__builtin_LINE()", "__builtin_COLUMN()", "__builtin_FILE()" and "__builtin_FUNCTION()"
written in a default argument are of the call that leaves the argument out: where what is
called begins, and the function the call is in ("std::source_location::current()").
In one of a constructor's it is where the object is made: the first token of what makes it
("H(1)", "= 1", "{1}" in a list), its name for "H h(1)", "H h{1}" and "H h", the closing
brace for what a list leaves out, and the constructor, or the class where none is written,
for a member or a base nothing is said of.
"__builtin_FUNCSIG()" gives what `__FUNCSIG__` is in that function, its whole signature.

A reference that is a variable of a namespace and that another object file defines
("extern T& x;") is a pointer read from that variable. One defined here is not made yet.

A class that declares its copy or its move assignment is given no other, so the operator=
chosen among those it declares, and those "using Base::operator=;" brings in, is the one called
even where it does not take the value exactly ("ObjectPtr = DerivedPointer" by
"operator=(UObject*)").

The destructor that "delete" calls for a class with an operator delete of its own (or a
base's) frees the object with that: the one that takes the address alone, else the one that
takes the size too.

A function template's instance that the program specializes itself ("template <> float
Abs(float a) { ... }") is that function: it is not one of the functions a call chooses among,
the template is, and where the instance's body is wanted the specialization declared with the
instance's type is it (function_definition). It has the instance's name, and unless it is
inline it is this object file's own, generated where it is used. (The template's general body
was generated for it before, which is not what the program says: FMath::Abs(float) is such a
function.)

"c ? a : b" with an object of a class on one side and, on the other, something that is not
of that class: a value of the class, with the class operand's qualifiers, if a constructor
that is not explicit makes one from the other side and nothing converts the other way (the
class has no conversion function to a number or a pointer; of two classes, neither is the
other's base and only one is made from the other). Whichever side is chosen makes the object
where it is wanted, with no copy between.

An object made from braces by a constructor that takes a std::initializer_list: braces mean
that constructor where every argument is something an element is made from. The elements are
made in an array, and the list is where the array begins and where it ends (or how many it has, if the
library's class is written so). The array lasts as long as the expression, or as long as the
variable where a variable or a member of it holds the list. Of
several such constructors, templates included, overload resolution chooses.

A fold expression is its pattern once for each element of its packs: with a comma, one after
another; with an operator that is a function for the operands, a call for each with what is
made so far on the left ("(*this << ... << args)"), or on the right in a right fold. Those with "&&"
and "||" stop at the element that decides.

goto: a label is a block. A goto back to a label ends what was declared since, as a break
does, if the statement the label is in is still open; a goto forward is followed where the
same objects are alive at the label as at the goto (as many, and the last made the same one),
into a statement too ("goto L; ... else { L: ... }", into a loop's body), since a local's slot
is made where the function begins. One forward out of the scope of an object with a
destructor, or past the declaration of one, is not.

A template argument that is a function's name ("Release<DeleteThis>()", for "template <auto
DeleteFn>") is a value whose TArg says so (kArgFunction): the function's declaration, with a
pointer to its type. In the instance the parameter's name is the function's address, so a call
through it is a call of the function; passed on to another template it is the same argument.
Its name is "$1" and the function's whole name. An argument for a parameter declared "auto"
is written with its type first: "$M", the type, then "0" and the number or "1" and the
function. (A number written with no type of its own keeps whether it was an int, unsigned, or
a long long of either kind, in TArg::reserved2, which is what the parameter then is.)

A member function of a class template that the program defines for one instance of the class
("template <> FShaderType& TShader<A>::GetStaticType() { ... }", or with the class named by a
typedef of the instance) is that instance's function alone: function_definition gives it for
that instance, before the template's own definition, and never for another instance (it was
chosen by its type, which every instance's has). It is this object file's own unless inline.

Whether an object converts to a number or a pointer (std::is_convertible_v<T, U*>) is judged
as an argument given to a parameter is: by the class's conversion functions. A cast of an
object to a pointer goes through the conversion function that is not explicit, if there is
one, before "explicit operator bool". An index that is an object is what its class's one
conversion function to a number or an enum gives.

A call that writes template arguments, "f<T>(x)", takes any argument that converts to a
parameter the written arguments settle ("const TSubclassOf<T>&" given a UClass*): nothing is
deduced from it, and the conversion is checked once the function's type is made. A pack whose
elements are all written, one for each argument left ("Broadcast<I, Ps...>(params...)"), is
what is written.

A call through a pointer to a member function finds the part of the object the function is
given by the classes' layouts, so a class named by a declaration before its definition is the
same class.

A function template whose parameter is a reference to a less qualified type than the
argument's ("TArray<T, A>&&" given a const TArray) is not a candidate: deduction fails there,
where it would succeed but for the qualifiers.

A list in braces among a constructor's arguments in parentheses ("FRDGTextureDesc(D, {X, Y},
N)", "T x(a, {b, c})") has no type: the constructor is chosen with it taking any class, and it
must then make the parameter it is given to. A std::initializer_list is made from a list with
no constructor, so it is the better conversion; "T({a, b})" by the constructor that takes one
is made as "T{a, b}" is.

A function template's name with its arguments written, as a value ("(Ctor)InternalConstructor<T>",
"&f<A>"), is the function of the instance those arguments make, where the template is the only
declaration of that name: deduce_call is asked with kDeduceAddress, which takes no call's
arguments, and the function is noted for the name's node as a call's is.

"new (args) T" with placement arguments uses the class's own operator new, or a base's, before
any other (every UObject class declares one taking "EC_InternalUseOnlyConstructor, Outer, Name,
Flags").

A lambda's capture with an initializer is not named until its initializer is read, so
"[x = x + 1]" reads the x around the lambda. The initializer of such a capture of a lambda
inside another lambda is read in the outer lambda's body: what it names is captured by the
outer lambda.

"if constexpr (requires { m.f(); })" in a function body is judged as the body types it
(body_requires): each requirement that is an expression is well-formed or certainly not (a
member a class and its bases do not declare), with the body's "this" and names. The typer a
requires-expression is otherwise judged by, which has no class, keeps what it finds apart
(Typer::variant), so it does not stand for the body's own typing of the same nodes.

A class's operator new and operator delete are static members whether or not they are
declared so: overload resolution gives them no object.

"enum class A::E : T { ... }" defining an enum declared in A, "enum class E : T;": the parser
gives the declaration the definition's scope, so the enumerators are found through either, and
both are one type.

A function template's parameter "TArray<T*, A>&" is not deduced from an object of a class
whose bases include only specializations of TArray whose arguments certainly differ from it
("TArray<Comp*, A>&" given a TInlineComponentArray<Scene*>): that template does not take the
call, which leaves the one that does to be chosen.

A function template whose parameter names only template parameters already deduced, as types,
from the arguments before it, and is a specialization of the class template the argument is
another specialization of ("operator*(T, const TVector<T, 3>&)" given a float and a
TVector<double, 3>), does not take the call.

Designated initializers, "{.a = x, .c = y}": the members are filled in order, each that the
list leaves out by its own initializer. A local declared "auto& __restrict x" is deduced as
"auto& x" is; "__builtin_launder(p)" is p.

A static member of a class template declared "static inline" in the class with a value of zero,
a number or a pointer ("static inline SubsystemType* Instance = nullptr;"), is defined by each
object file that uses it, zero, as one the program keeps (inline_zero_member). One with
another constant has that as its value, and one whose value is not a constant is made when the program starts.

A constructor's member initializer whose name the parser found as something else, a parameter
named as the member is ("Data(Data)"), is matched to the member by its name.

Variables of namespaces defined here are generated before any function, so that each one's
fate is known when a function names it:

- An object of a class that needs nothing done to make or end it (no constructor declared, no
  member initializer, no table of virtual functions, nothing to end: zero_object) is zero
  bytes. A reference bound to such an object ("T& r = x;", as Unreal's trace channels and
  events are) is a constant holding its address.
- An object made by a constructor, and a number whose value is not a constant, are zero bytes
  that a function "global.init.<n>" computes when the program starts; llvm.global_ctors runs
  them in the order the variables are declared. An object that must be ended is ended by
  "static.end.<n>", given to atexit, as a static local's is. One whose initializer cannot be
  generated is not defined, and a function that names it is not generated. (They were named
  as variables some other object file defines, which would not link.)
- An inline variable is each object file's that uses it, "linkonce_odr" in a comdat of its
  own, which the program keeps once. One made when the program starts is made by a function of
  its own ("??__E" and the variable's name, in a comdat too), which llvm.global_ctors runs with
  the variable as its key, so that it runs once, with the variable that is kept.
- A const object of a namespace (not constexpr, not extern) is the object file's own,
  "internal", with its name; it is read where the module keeps it. A number of one written in
  parentheses or braces, "inline const float X(90.0f)", is read as one after "=".

".m = x" of a member of an unnamed union in the class writes x where that member is. An array
member given empty parentheses in a constructor, "Pad()", is zeros.

"Base::operator[](i)" calls the operator function of the class the qualifier names.
"__builtin_huge_val", "__builtin_inf" and "__builtin_nan" ("" or "0") are constants.

A pointer to a class converted to a pointer to its base that is more qualified too ("const
FField*") is a worse conversion than one to the base as it is: of "CastField<T>(FField*)" and
"CastField<T>(const FField*)", the first is chosen for an FProperty*. And a function template
whose parameter "T" was deduced from an argument before as another type than this argument's
("Clamp(int, int, EnumValue)") does not take the call.

"decltype(x) x;" outside every function and template, defining a variable of a namespace
declared before ("extern TDelegate<...> D;" then "decltype(D) D;"), is the type of the
variable's first declaration.

A class with a member that is a lambda's closure ("TRDGLambdaPass<P, decltype(Lambda)>") is
laid out once the generator has laid out the closure: semantic analysis cannot know the
closure's size (Why::Closure), and the generator gives it each closure's size as it lays one
out (Sema::closure_sizes), laying out the lambdas of the function it generates first where a
local variable's class needs one. A closure passed to another function is as large as it was
found to be there. Such a member is made from a closure by braces or a member initializer:
its bytes, or, for one that holds copies of objects, each copied (or moved, from one about to
end) by its constructor, and ended with the class's object. The lambda written in the
initializer itself is the member's, and not ended as a temporary.

"&T::operator()" of a lambda's closure is a pointer to its call operator, a member function
that is const unless the lambda is mutable: the traits RDG uses to read what a pass's lambda
takes ("TLambdaTraits<decltype(&T::operator())>") match it.

A lambda that captures the enclosing function's parameter pack ("[&Args...]", "[vs...]")
captures each element as a variable of its own (Capture::element). In the lambda's function the
pack's slots are as the enclosing function's are, each holding the address of the element or
of the closure's copy, and "pattern..." in its body goes through them as there. A lambda that is
itself expanded, "[&a] { ... }...", captures its own element alone.

A lambda's closure holds "this" only if the lambda captures it: written in its captures, or by
a default capture where its body names "this" or a member that is not static (as the typer
finds the name, for one the parser does not). A closure that is small enough is then passed
in a register as clang passes it. (The closure of a lambda written in a constructor's member
initializer is found by its lambda where the instance its type names differs from the one its
body is typed in.)

A fold over numbers with a built-in operator ("(0 + ... + vs)") applies it, in the type the
two operands promote to, element by element.

A default argument is an expression of where the function is declared: it is typed there, in
the function's instance if it is a template's (`body_begin` on the declaration that writes
it), and generated in the caller.

A closure that holds objects is made where it is kept (a variable, an argument, a capture, a
member, a function's result), and `delete` ends what it holds. An array of closures is made,
copied and ended element by element.

Vectors: `v[i]` of a vector that is a value is `extractelement`; `-v`, `+v` and `~v` work element by element, and a comparison of two vectors gives a
vector of signed integers as wide as the elements, all ones where it holds (`long` elements
for 32 bits, which is the type clang gives it here). Microsoft's `127i8` and `5ui16` are a
`char` or a `short` or the unsigned type of that width. Variables of namespaces with those types whose initializer is a constant. A function other
object files can call is always generated; one they cannot (`static` or `inline`) only when
something generated calls it, as clang does, which is what keeps the thousands of inline
functions in the compiler's own headers out of every module.

Objects of the classes the generator handles (`plain_class`): no virtual base, at most one
table of virtual functions, no member that is a bit-field, and bases and members that are
handled too. Such an object is so many bytes to
LLVM, `[size x i8]` with the layout's alignment, and a field is addressed by the offset the
record layout gives it, through unnamed members and bases. They can be locals, with `{}`,
`{a, b}` or another object as the initializer, be copied by assignment (`memcpy`), and be
reached through pointers and references. Member functions of classes that are not templates
are generated with `this` as their first parameter, `static` ones without; a member named
alone is `this->m`; a call passes the object's address, moved to the base's part of the
object when the function is a base's. A member function defined in its class is inline, and
generated only when called.

Objects are passed and returned as the Windows x64 convention has it (`param_passing`,
`result_passing`). An object of 1, 2, 4 or 8 bytes is passed as an integer of that size, any
other by the address of a copy the caller makes. A result goes through a pointer the caller
gives before the arguments (`sret`, after `this`), unless the object is that small, its class
is an aggregate (no base, no member that is not public), and the function is not a member
function with `this`: then it comes back as the integer. An expression that is an object is
always an address in the generator: a call's result is written where the caller wants it (a
variable being initialized, the function's own result) or into a temporary slot, and the
slots are put at the function's start once its body is done. A reference parameter given a
value that is not an object gets a temporary too. Lists of initializers fill nested objects
and arrays.

Constructors. Where an object is made (a variable, a temporary `T(a)`, a member, an argument
or a returned value of class type), `construct_into` asks semantic analysis which constructor
what is written means (`body_constructor`) and does that: a constructor of the class's own is
called with the arguments written, and returns the object's address as the Microsoft
convention has it; where the class has none (`T x;`, `T x{}`), the members' own initializers
are stored, after zeros if parentheses or braces are written; a copy is the bytes; and where
no constructor is called (an aggregate's braces, a value that is the object) the list fills
the members, those it does not reach getting their own initializers. A constructor's
definition makes each base and then each member in the order they are declared, from its
initializer in the constructor's list if it has one, and then runs the body.

Functions in templates' instances. A call that semantic analysis resolved to a function
template's specialization, or to a member of a class template's, names the function and the
instance. The generator asks for that pair (`Module::wanted`), and generates it like any
other function: the template's body typed in the instance (`body_begin` with the instance),
its types read there, under the name the instance gives it (`sema_mangle`), and `linkonce_odr`
since every object file that uses it makes it. An instance of a function template declared
`static` in a namespace is `internal`, this object file's own. Nothing is generated for a template itself.

A reference or a pointer to an object of a derived class, used as one to a base class, is
moved to the base's part of the object, which the layout places (`class_offset`): in an
argument, a reference being bound, a returned reference, a cast, a pointer conversion. A null
pointer stays null. `static_cast` back down subtracts. A cast to a reference of the same
class, which is what `std::move` and `std::forward` are, is the same object. A call's
arguments are evaluated last to first, as MSVC and clang-cl do on Windows; the initializers in
braces, and the operands of `<<`, `>>`, `,`, `&&`, `||` and `->*`, go first to last. An argument
left out is its parameter's default, generated where the call is. `if constexpr` generates
only the branch taken, and declares only that branch's variables; `if consteval` takes its
else. A static member of a class that is not a template is a variable like any other, and
its definition outside the class is generated.

Virtual functions. A call of one loads the object's pointer to its class's table, and the
function from the slot `sema_vtable_place` gives it; a function named with its class
(`Base::f()`) is called directly, and so is one called on a whole object, a variable, member or temporary
that is no reference (`Local.f()`, `T().f()`), as nothing else can be there. A class with virtual functions is plain too if it has one
table, at its start, and no destructor in it: an object is then its bytes and the pointer to
the table. Whatever makes an object stores the pointer (a constructor after its bases', a
copy after the bytes, so that a copy of a derived object's base part is a base object), and
an assignment leaves the pointer as it is. Such an object is never passed in a register.
The module defines the table of each class it makes an object of (`emit_table`), as one
array of the functions' addresses under the table's mangled name, and asks for those
functions. The tables have no run-time type information before them, which is how Unreal is
compiled (`/GR-`); a compile with it on would need that slot too.

Destructors, and copies of a class's own. A class may have a destructor, a copy or move
constructor and an assignment operator of its own. `bytes_class` says whether copying an
object is copying its bytes, and `needs_destruction` whether ending one does anything. An
object that needs destroying is destroyed where its life ends: a variable at the end of its
block, and on every other way out of it (the generator keeps the list of what is alive, and
a `break`, a `continue` or a `return` destroys what it leaves, last made first); a temporary
at the end of the expression statement, condition or initializer it is made in, unless a
reference is bound to it, when it lives as long as the reference; a parameter passed by
value by the function that was called, as the Microsoft convention has it, which is also why
such an object is always passed by address. A destructor's definition runs its body and
then destroys the members and the bases, last made first; a `return` in it goes there. A
copy calls the class's copy constructor, or with none of its own copies base by base and
member by member; an assignment likewise.

Exceptions are generated as clang-cl generates them for the Microsoft model. `throw` calls
`_CxxThrowException` with a ThrowInfo that lists what may catch the object: the class and each
of its bases (a virtual base by its vbptr and vbtable entry), or for a pointer, a pointer to
each and `void*`, its pointee's qualifiers in the ThrowInfo. A try block's calls are invokes that
unwind to a `catchswitch` with a `catchpad` for each handler (`__CxxFrameHandler3`); a handler
is a funclet left by `catchret`, and a class caught by value is destroyed as it is left. A
function-try-block puts the body, and a constructor's member initializers, in a try, and a
constructor's handler that ends throws again. Under `/EHsc` (which predefines `_CPPUNWIND`, and
which UBT gives every module of an editor build) an exception also destroys what it passes: a
call made while locals, temporaries, finished parts of an object or array being made, or a
constructor's finished bases and members have destructors to run is an invoke whose cleanup pad destroys them, newest first, and goes on to
the try's `catchswitch` or the caller (`eh_mark`, `eh_end`). Calls of destructors, of functions
declared `noexcept` and, as `/EHsc` allows, of C functions are plain calls. `__try`/`__except`/`__finally`/`__leave` use `__C_specific_handler`,
and any call in a `__try` is an invoke. A `__finally` block is a function of its own, as in clang (`emit_seh_helper`): called at the block's
end, on each other way out of the `__try` (as the destructors are, `destroy_down_to`), and in a cleanup pad. It and a filter's function
find the variables of the function they are in through `llvm.localescape` and `llvm.localrecover`. A `return` or a `goto` out of a `__finally`
block is undefined, as in clang: nothing is generated for it but that it is never come to. Not yet: a block that names a parameter pack or the variable the function's result is made in.
When the constructor in a `new` throws, the memory goes back through the matching `operator delete`,
and a static local variable whose initializer throws is made again by the next call.
A class's virtual bases are destroyed too when something made after them throws, by the constructor of
the whole object. A destructor may have a function-try-block.

A virtual destructor has one slot in the class's table, and what is there is not the
destructor but the function `delete` calls (`??_G`): it destroys the object and then, if its
second argument is not 0, frees it with `operator delete`. The module defines that function
with each table it defines (`emit_deleter`). A class with an `operator delete` of its own has
it called there instead. A destructor of a class with a table first
points the object at that class's own table, so that a virtual call made while the object is
being destroyed reaches the class being destroyed and not one derived from it.

A member that is a reference is the address it holds: reading the member reads through it, a
constructor's initializer or a list binds it, and a copy copies the address.

Vectors. A GNU vector type (`__attribute__((vector_size))`, which is what `__m128` and its
kind are in clang's headers) is a value of LLVM's vector type: passed and returned as it is,
kept in a slot like a number, a member of a class at the layout's offset. The arithmetic and
bitwise operators work element by element, a cast between two vectors of one size is the
same bits, `v[i]` is the element in memory, and a list fills the elements. Loads and stores
of a vector claim no alignment, since a member of a packed class may be anywhere. In a mangled name a vector is the union or
struct the Microsoft headers have for it (`T__m128@@`, `U__m128d@@`, `T__m128i@@`, and so
for 256 and 512 bits), any other `__clang::__vector<element, count>`.

The compiler's own functions (`builtin_expr`, `vector_builtin`). Semantic analysis gives a
call of one its type and names no function for it; the generator writes what the function
means. `__builtin_expect` is its first argument, `__builtin_is_constant_evaluated` is false
(but true while the initializer of a `constexpr` variable, or of a `const` integer, is worked out as a constant),
`__builtin_unreachable` and `__builtin_trap` end the block, and the bit counts and rotations
are LLVM's intrinsics (`llvm.ctpop`, `llvm.ctlz`, `llvm.cttz`, `llvm.fshl`, `llvm.fshr`). The C library's
math functions may be called by their `__builtin_` names with no declaration: `__builtin_floor`,
`ceil`, `fabs`, `fma` and others that round, compare or copy a sign are the LLVM intrinsics clang
uses, and the rest (`__builtin_exp2`, `__builtin_log2`) are calls of the library function. Of
those the vector headers are written with: `__builtin_ia32_shufps` and `shufpd` (128 and 256
bits) are a `shufflevector` whose places are worked out from the immediate,
`__builtin_shufflevector` one whose places are its arguments (-1 is any element), the square
roots are `llvm.sqrt`, and the comparisons (`cmpltps` and the rest) are an `fcmp` widened to
elements of all ones or zero. `pshufd` and the blends are shuffles too. `sqrtss` and `sqrtsd`
take the root of the first element and put it back. `__builtin_convertvector` is the cast
LLVM has for the two element types (`sitofp`, `fptosi`, `fpext`, `sext`, ...), the
`__builtin_elementwise_` minimum, maximum and absolute value are `llvm.smin`, `llvm.umax`,
`llvm.minnum`, `llvm.abs` and their kind, and `__builtin_nontemporal_store` is a store
without the hint. The rest are the instruction's own intrinsic in LLVM, called with the
arguments as they are (the table `directs`): rounding, the minimum and maximum, reciprocal
and its square root, the sign masks, the conversions to integers that round as the processor
is set to or cut, the shifts by an immediate, `pshufb`, `insertps` and the packs. Those
instructions need the processor features the compile is for: the engine's compiles pass
`-msse4.2`, and so do the tools that give the modules to clang.

An operator the program overloads is a call of the function semantic analysis chose for it
(`operator_call`): the operands are the arguments, and for a member the first is the object it
is called on. That covers the binary, unary, assignment, increment and subscript operators
and `a(b)` on an object with `operator()`. `x++` passes the extra int. `a != b` may be
decided by an `operator==`, whose answer is turned around, and a comma by an `operator,`.

Classes with several tables of virtual functions: a constructor stores each table's address at
its place. Each table is named "??_7C@@6B" and, where there are several, the class that
brought in its pointer ("??_7C@@6BB@@@"). An override of a later base's function moves
"this" back by that base's place on entry, and a call of it, virtual or not, passes the
object's address plus that place. The destructor slot of a table not at the object's start
is a thunk, "??_EC@@W<place>EAAPEAXI@Z", that moves "this" back and calls the class's "??_G".
A function that overrides functions of two bases ("_getUObject" of each of a UObject's
interfaces) takes "this" where the first is; the later table holds an adjustor thunk, named
as the function with its access letter replaced by the adjustor's and the adjustment
("?_get@T@@W7EBA..."), which moves "this" back and calls the function.

The sections below cover the rest, up to what whole editor builds need: classes with virtual
bases, `dllexport` and `dllimport`, closures and dynamic initializers among them.
What is still left out is named in the module, function by function (`; not generated: ...`),
and such a file goes to clang-cl. The UE compile suite ([developing-on-linux.md](developing-on-linux.md))
counts those files and groups them by cause.

### How it is checked

By running it. `tools/ir/gen_ir_cases.py` takes each case in `tests/ir/cases` (`<name>.case`), which
defines `int run()`: clang compiles the case itself with a `main` that prints what `run()`
returns, and that is the answer. Then `jcc-frontend --ir` writes the case's module, clang
compiles the module in place of the case, once at `-O0` and once at `-O2`, and both programs
must print the same number. A case whose result depends on undefined behaviour shows up as a
difference between the two, which is how two of the first cases were found to be wrong
themselves. The module is then written beside the case (`<name>.ll`), and the unit test, which
needs no clang, requires the same text. A case is a file of its own so that changes adding cases
at the same time do not conflict; `--only <name>` checks just the new ones.

Running a case does not show that its functions could be called from code clang compiled,
since both sides of every call are ours. So the tool also compares each function's signature
with the one in clang's own IR for the case: the machine type of the result and of each
parameter, and which parameter is the pointer a result comes back through.

| | |
|---|---:|
| Cases | 319 |
| Functions generated in them, all computing what clang's do | 2980 |
| Signatures the same as in clang's IR (the others are lambdas' functions, which are named differently, and one clang inlines) | 2676 |

On the 72 quick-benchmark compiles, 264,846 functions should be defined: those of namespaces
and of classes that other object files can call, and the static, inline and instantiated
ones that something generated calls (most of them the same header functions counted once for
each compile that uses them). All 264,846 are generated: every one of the 72 compiles
has every one of its functions generated. LLVM
accepts all 72 modules (`clang -msse4.2 -c` on each). The count of functions that
should be defined grows as more are generated, since a function is only asked for by one
that was generated. Writing all 72 modules takes 7.6 s after parsing.
(A function declared `static` after an attribute, as the compiler's own headers declare
theirs, was counted as one other object files could call; without those the count that
should be defined fell by about 8,700.)
