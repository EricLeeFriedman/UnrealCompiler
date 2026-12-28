# The memory core (`src/base`)

Everything in the compiler gets its memory from here. The rule from the plan is: no
general-purpose heap (malloc, new, std containers) anywhere after startup. All memory comes
from arenas carved out of large virtual reservations. Committing more pages to a growing arena
is allowed; that is the OS backing reserved memory, not a heap allocation.

The library is `uc_base` (namespace `uc`, include root `src/`). It has no dependencies beyond
the C runtime and the OS virtual-memory calls.

| Header | What it gives you |
|---|---|
| `base/core.h` | `u8`..`u64`, `UC_CHECK` / `UC_ASSERT` / `UC_FATAL`, `UC_ASSERT_PLAIN_DATA`, `Id<Tag>`, `Str`, `Slice<T>` |
| `base/atomic.h` | `atomic_load` / `atomic_store` / `atomic_add` and friends on plain integer fields |
| `base/os.h` | reserve / commit / decommit / release, syscall counters, heap-free `os_write` |
| `base/arena.h` | `Arena`, `arena_push`, `push_array<T>`, reset, `temp_begin` / `temp_end`, `arena_trim` |
| `base/thread_arenas.h` | two scratch arenas per thread, `scratch_begin` / `scratch_end` |
| `base/array.h` | `Array<T>`: growable, arena-backed, 32-bit indices |
| `base/hash.h` | `hash_bytes`, `hash_u64` |
| `base/hash_index.h` | `HashIndex`: hash set of ids for interning (keys live in your table) |
| `base/hash_map.h` | `HashMap<K, V>` keyed by `u32`, `u64` or `Id<Tag>` |
| `base/string_table.h` | `StringTable`: strings to dense `StrId`s |
| `base/heap_guard.h` | `heap_seal()`, `heap_allow_begin` / `heap_allow_end`, allocation counters |

Each header starts with a comment that states its contract. This page is the overview.

Every type here is plain data: no constructors, no destructors, valid when zero-filled, set up
and torn down by explicit functions. Declare one as `Arena a = {};`, never `Arena a;`. The
rule and the reasons are in [coding-standards.md](coding-standards.md).

## Arenas

```cpp
uc::Arena tu = {};
uc::arena_init(&tu, {.reserve_size = uc::gigabytes(8), .name = "tu"});  // startup: one syscall

Token* tokens = uc::push_array<Token>(&tu, count);   // a pointer bump
...
uc::arena_reset(&tu);                                // O(1); pages stay committed
```

- `arena_init` reserves address space only. Pages are committed in `commit_chunk` steps
  (64 KiB by default) as the position moves up.
- Memory never moves. A pointer is valid until the arena is reset below it.
- `arena_push` returns uninitialised memory (debug builds fill it with `0xCD`, and fill freed
  memory with `0xDD`, so code that relies on stale or zero contents fails early). Use
  `arena_push_zero` / `push_array_zero` when you need zeroes. They write only what the arena had
  in use before: memory it never used is zero already, and a page nobody touches costs nothing.
- The reservation size is the hard limit for whatever lives in the arena. Hitting it is fatal
  with a message that names the arena; `arena_try_push` returns null instead, for callers that
  want to report "translation unit too large" themselves.
- When the system has no memory to give, a compile asks again until it has, for up to 60 seconds in all
  (`os_wait_for_memory`, which `jcc.exe` sets; other programs do not wait). After that `arena_push` is fatal too, with
  "out of memory" in place of "arena exhausted". Both messages say how much the arena holds, and the process ends with
  `kNoMemoryExitCode`.
- `arena_reset` never gives memory back, which is what makes the steady state syscall-free.
  `arena_trim` decommits, for use after an outlier job.
- An arena belongs to one thread. Nothing here takes a lock.

The plan's arena lifetimes map onto this directly:

| Arena | Owner | Reset |
|---|---|---|
| Process | the process | never |
| Snapshot | the snapshot store | destroyed when its inputs change |
| TU | one worker | `arena_reset` after each compile |
| Scratch | one thread (`thread_arenas`) | by `scratch_end`, which pairs with each `scratch_begin` |
| Output | one worker | after the object file is written |

### Scratch memory

Each thread calls `thread_arenas_init()` once when it starts and `thread_arenas_shutdown()`
before it exits. After that:

```cpp
Str join(Arena* out, Str a, Str b) {
    Scratch scratch = scratch_begin(out);   // pass the arena your result goes into
    char* tmp = push_array<char>(scratch.arena, a.len + b.len);
    ...
    Str joined = push_str(out, Str{tmp, a.len + b.len});
    scratch_end(scratch);                   // on every path out: nothing does it for you
    return joined;
}
```

There are two scratch arenas per thread. Passing `out` as the conflict makes the callee take
the other one when the caller's `out` is itself scratch, so temporaries never land on top of a
result.

## Containers

All containers are plain structs bound to an arena. None of them has a destructor; they are
"freed" by resetting or destroying their arena. Elements must be trivially copyable.

**Give big tables their own arena.** When an `Array` is the last thing in its arena it grows
in place: no copy, no waste, and element pointers stay valid. In a shared arena it grows by
copying into a block twice the size and leaves the old block behind until the arena is reset.
That is fine for small lists, and wasteful for the token, AST and IR tables. Reservations are
address space only, so a dedicated arena per large column is cheap.

**Refer to things by index.** `Array` uses 32-bit indices. `Id<Tag>` is a typed 32-bit handle
whose zero value means "none", so zero-filled memory holds no dangling handles; tables keep
element 0 as a sentinel. Indices survive growth and make tables relocatable, which the
snapshot design depends on.

**`HashMap<K, V>`** is keyed by `u32`, `u64` or `Id<Tag>`, never by pointer. The all-ones key
is reserved as the empty marker and inserting it is a fatal error. Growth leaves the old
table behind in the arena (always less than the live table); pass `expected_count` to `init`
when you know it.

**`HashIndex`** is for interning anything that is not a string (types, constants, template
argument lists): it maps a hash to candidate ids and asks you to compare, so the keys stay in
your own table.

**`StringTable`** hands out dense ids in first-seen order, with id 0 for the empty string.
The stored bytes never move. Writes are single-threaded; concurrent reads are safe while no
thread is interning. A snapshot's table is read-only by construction, and a TU adds to its own
table (the overlay design comes with the frontend). `strtab_find_hashed` /
`strtab_intern_hashed` take a precomputed `hash_str(s)`, so a string probed in the snapshot's
table and then the TU's is hashed once.

## Proving there are no heap allocations

Three independent checks, all part of `build.py test`:

1. **Runtime guard** (`base/heap_guard.h`). Executables link the `uc_heap_guard` object
   library, which replaces `operator new` in all its forms and observes `malloc`. After
   `heap_seal()`, an allocation on any thread prints its size and aborts.
   `heap_allow_begin` / `heap_allow_end` is the per-thread escape hatch for calls into code we do not own (process
   spawning for the clang-cl fallback, the temporary LLVM stage).
   The test runner seals the heap around every test, so the whole suite fails if any code path
   it exercises allocates. `steady_state_makes_no_heap_allocations_and_no_memory_syscalls`
   runs four workers through 40 compile-shaped jobs each and requires exactly zero heap
   allocations and zero reserve/commit/decommit calls after warm-up.
2. **Source lint** (`tools/lint/check_no_heap.py`). Scans every file under `src/` for heap
   calls, `new`/`delete`, heap-backed std types and their headers, exceptions and RTTI. A line
   can be exempted with a trailing `// heap-ok: <reason>` comment.
3. **Symbol check** (`tools/lint/check_no_heap_symbols.py`). Runs `nm` over `src/base` and
   the objects of the whole compiler, lexer to backend, and fails if any has an undefined reference to malloc, free or
   operator new/delete. This catches allocations that come from templates (`std::stable_sort` takes a buffer), macros or
   compiler-generated calls.

A fourth check, `tools/lint/check_plain_data.py`, enforces the plain-data rule over `src/` and
`tests/` (see [coding-standards.md](coding-standards.md)).

Coverage of the runtime guard by platform:

| | `operator new` | `malloc` family |
|---|---|---|
| Windows, Debug | yes | yes (debug CRT allocation hook) |
| Windows, Release | yes | no |
| Linux (CI) | yes | yes |

Direct OS calls (`VirtualAlloc`, `HeapAlloc`) are not intercepted. Arena commits are counted by
`os_mem_stats()` instead, and the lint rejects the heap APIs by name.

In a program with worker threads, call `heap_seal()` once the worker threads exist and their arenas are reserved:

```cpp
int main() {
    start_workers();      // each worker: thread_arenas_init(), arena_init(...) for its TU arena
    uc::heap_seal();
    run();
}
```

## Building and testing

`build.py` builds everything and runs the tests; it needs only Python 3 and a compiler. Every
run compiles every file: there is no configure step and nothing to go stale. On Windows, from
an "x64 Native Tools Command Prompt for VS":

```bat
python build.py all --config debug
```

`--compiler clang-cl` builds with clang-cl (default: cl when it is on PATH). On Linux (used by
CI, including AddressSanitizer and ThreadSanitizer runs):

```sh
python3 build.py all --compiler clang++ --config debug --sanitize address
```

The programs land in `build/<config>/bin` (`--out` picks another folder). The flags every file
shares are in `compile_flags` in build.py: C++20, no exceptions, no RTTI, warnings as errors,
static CRT.

Run one test by name with `uc_base_tests <substring>`; `uc_base_tests --list` prints them.

## Are the tests themselves any good?

`tools/mutation/mutate_base.py` answers that by injecting bugs. It holds a list of about a
hundred deliberate one-line bugs across every file in `src/base` (off-by-one in a bounds
check, a dropped alignment, a wrong probe step, a skipped rehash entry, a thread-local made
global, and so on). For each one it applies the change, rebuilds, runs the tests and restores
the file. Every one of them must make the build or a test fail.

```sh
python3 build.py --compiler clang++ --config debug && python3 build.py --compiler clang++ --config release
python3 tools/mutation/mutate_base.py --build build/debug --build build/release
```

Every mutant is a whole build, so it takes an hour or more; it is run by hand after changing
`src/base` or its tests rather than on every test run. A surviving mutant means a missing test: add the test, not an exception.

## Adding code that needs memory

- Take an `Arena*` for results. Use `scratch_begin` / `scratch_end` for temporaries.
- Pick a reservation size that is a real upper bound, and let exhaustion be the error path.
- Do not add a general-purpose allocator, free lists that outlive a reset, or a container with
  a destructor. If something seems to need one, it probably wants its own arena.
