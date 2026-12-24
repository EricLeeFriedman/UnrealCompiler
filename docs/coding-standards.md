# Coding standards

Rules for everything under `src/`, and for `tests/` except where noted. They exist to keep the
compiler fast and its behaviour visible: the cost of a line of code should be readable from
that line. `python build.py test` enforces the first four.

1. **No heap.** Memory comes from arenas. See [memory.md](memory.md).
2. **No exceptions, no RTTI.**
3. **Plain data: no constructors or destructors.** The rest of this page.
4. **Zero is the default.** A zero-filled struct is a valid, empty value of its type.
5. **Refer to data by 32-bit index or `Id<Tag>`, not by pointer**, so tables stay relocatable.

## Plain data

A type is a struct of fields. It has:

- no constructor, including `= default` and `= delete` ones
- no destructor
- no default member initializers (`u32 count = 0;` inside a struct)
- no copy or move constructor or assignment operator, deleted ones included
- no virtual functions and no base classes
- no member that breaks any of the above (`std::atomic`, `std::mutex`, `std::optional`, ...)

Member functions, operators such as `==` and `[]`, `static constexpr` constants and nested types
are fine: they add no hidden work.

A type that follows this is trivially default-constructible, trivially destructible and
trivially copyable. That is what makes these true everywhere in the codebase:

- `push_struct_zero<T>(arena)` and `push_array_zero<T>(arena, n)` hand back live objects.
  Nothing has to be "constructed" afterwards, so there is no placement new anywhere.
- Resetting an arena frees everything in it, with no calls owed to anything.
- Any value can be copied with `memcpy`, stored in an `Array`, written into a snapshot.
- A thread-local or global of the type costs nothing at thread start, thread exit or before
  `main`.

### Setting up and tearing down

Setup and teardown are functions you can see at the call site:

```cpp
Arena tu = {};                       // all-zero: valid, means "not initialised"
if (!arena_init(&tu, {.reserve_size = gigabytes(8), .name = "tu"})) return false;
...
arena_destroy(&tu);                  // back to all-zero
```

- Name them `x_init` / `x_destroy` (or `x_shutdown` for a subsystem), or `begin` / `end` for a
  pair that brackets a region of code (`temp_begin` / `temp_end`, `scratch_begin` /
  `scratch_end`, `heap_allow_begin` / `heap_allow_end`).
- There are no scope guards. Every `begin` needs its `end` on every path out of the function,
  so give functions that hold one a single exit, or end it before each `return`.
- An init function that needs a non-zero value writes it itself. If a field's "none" value is
  not zero (a POSIX file descriptor uses -1), the init function sets it and the struct's
  comment says so; code must not touch such a struct before init.

### Zero is the default

Pick representations so that zero means empty, none or off: `Id` value 0 is "none", a null
`base` is an uninitialised arena, an enum's default enumerator is 0. For options structs, 0
means "use the default" and the function that reads it supplies the default
(`ArenaDesc::commit_chunk`, `ThreadArenasDesc`, `StringTableDesc`), so callers write only the
fields they care about: `{.reserve_size = megabytes(16)}`.

### Initialise locals

Without constructors, `Arena a;` on the stack is garbage. Always write `= {}`:

```cpp
Arena arena = {};
Array<Token> tokens = {};
RequestFields fields = {};
```

or initialise from a value (`Temp t = temp_begin(&arena);`). Globals, statics and
thread-locals are zeroed by the language. If a local is overwritten in full by the very next
call and the zero fill would be measurable, skip it and say why on the same line with
`// plain-data-ok: <reason>`. Do not zero things twice: memory from a `*_zero` push is already
zero.

### Shared counters and flags

Declare them as ordinary integers and go through `base/atomic.h` for every access:

```cpp
struct Stats { u64 compiles; };          // plain data
atomic_add(&stats->compiles, 1);
u64 n = atomic_load(&stats->compiles);
```

`std::atomic<T>` is not used as a field or global: it has a constructor and no copy, which is
what once forced placement new on every struct that held a counter.

### When a constructor or destructor is really required

Only when the language leaves no other way:

- **A member we do not own has one.** If a struct must hold a third-party object by value (an
  LLVM type in the temporary LLVM stage, say), that object has to be constructed and destroyed.
  Keep such types inside the file that talks to the library, hold them behind a pointer where
  possible, and mark the construction with `// plain-data-ok: <reason>`.
- **Running code before `main`.** A static object's constructor is one way; a plain variable
  with a function-call initializer does the same without a class, and is what we use
  (`heap_hooks.cpp` installs the debug CRT hook this way, and tests register themselves this
  way). Keep these rare: prefer an explicit call from `main`.

Things that look like reasons and are not: enforcing an invariant (do it in the init function),
default values (zero is the default), releasing a resource on early return (call `end` before
the return), preventing copies of an owning struct (pass a pointer, and say in the type's
comment that there is one owner).

What remains in the tree today:

| Where | What | Why |
|---|---|---|
| `src/base/atomic.h` | `std::atomic_ref<T>` temporaries | The standard's way to do an atomic operation on a plain integer. It is a pointer that lives for one expression and owns nothing. |
| `src/base/heap_hooks.cpp` | a before-`main` initializer (no class) | The hook library must arm itself in any executable that links it. |
| `tests/base` | `std::thread` in the test runner; tests self-register before `main` | `src/base` has no thread API of its own to test with. |
| `tests/server/fake_compiler.cpp` | `std::string`, `std::vector`, `std::filesystem` | A stand-in for clang-cl, built as an ordinary C++ program on purpose; it is not compiler code. |

## Data-oriented design

These rules are about how data is laid out and walked. They apply to all new code, and the
backend (`src/backend`) is written to them from its first file.

- **Write for batches, not single items.** Design for the batch, not the item. A function takes a
  `Slice` of things and loops inside, instead of being called once per thing; a pass walks all the
  instructions of a function, all the functions of a module. There is no `Instruction` object with
  methods: there is an array of instructions and code that transforms the array. A function that
  handles one item is the special case, written only when a caller truly has one.
- **Lay data out for the code that reads it.** Things of one kind live together in a flat array of
  small plain structs, referred to by 32-bit index. Fields a pass reads together are stored
  together; a field only one pass needs goes in a parallel array of its own, indexed the same way,
  so the other passes do not pull it through the cache. Walk arrays in order. Prefer sorting or
  grouping the data once to branching on its kind for every item.
- **No pointer chasing.** No linked nodes, no per-item allocation, no virtual calls, no tree of
  objects that own each other. A relation is an index, or a range of indices into another array.
- **Memory comes and goes in bulk.** Arenas only ([memory.md](memory.md)): allocation is a pointer
  move, and a whole phase's memory is released by resetting its arena, never item by item. Work
  that repeats (a function, a file) uses a scratch arena that is reset between repetitions.
- **Make the common work parallel by construction.** A unit of work (a function in the backend, a
  file in the frontend) reads shared data that nobody writes and writes only its own arena, so
  units run on any number of threads with no locks. Results are joined in a fixed order, so the
  output is the same bytes at any thread count.
- **Measure, then choose.** Know the sizes: how many items, how many bytes each, how often the
  code runs. A layout or a shortcut chosen for speed says what was measured.

## Enforcement

- `UC_ASSERT_PLAIN_DATA(T)` (`base/core.h`) is a compile-time check. Put it after every type
  that other code builds on.
- `tools/lint/check_plain_data.py` scans `src/` and `tests/` for constructors, destructors,
  default member initializers, `virtual`, placement new, `std::atomic` and similar std types,
  and uninitialised locals of project types. It runs in `build.py test` as `lint.plain_data`.
  It skips a folder that holds `UNREAL_STYLE.txt`: code compiled inside the engine tree, in
  Unreal's style (`tests/bench/ue_core`).
- `tools/lint/check_no_heap.py` and the runtime heap guard cover rule 1; the build flags cover
  rule 2.
