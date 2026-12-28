# JCC: instructions for Claude

The compiler is this folder, `JCC`. Run every command from here; the paths below start here, except `.github`, which is at the top of
the repository.

Read [docs/coding-standards.md](docs/coding-standards.md) before writing C++ here. The rules
that are easiest to break by habit:

- **No constructors or destructors.** Types are plain structs: no constructors (not even
  `= default` or `= delete`), no destructors, no default member initializers, no virtuals, no
  RAII scope guards, no placement new, no `std::atomic` / `std::mutex` / `std::optional`
  members. Set things up and tear them down with explicit `x_init` / `x_destroy` or
  `begin` / `end` functions. Do not add a constructor "to be safe"; if you believe one is
  truly required, the standards page lists the only accepted reasons.
- **Zero is the default.** A zero-filled struct must be a valid empty value. In options
  structs, 0 means "use the default".
- **Initialise every local struct**: `Arena a = {};`, never `Arena a;`.
- **No redundant work.** Do not zero memory that is already zero, initialise something that is
  about to be overwritten, or add a defensive step without knowing what it defends against.
- **No heap.** Memory comes from arenas (`docs/memory.md`). No `new`, `malloc`, std
  containers, `std::string`, `std::function`, `std::thread`.
- **No exceptions, no RTTI.**
- **Shared counters** are plain integers accessed through `base/atomic.h`.
- **Refer to data by 32-bit index or `Id<Tag>`**, not by pointer.
- **Write for batches, not single items.** Functions take a `Slice` and loop inside; data of one kind lives in a flat array, with fields laid out for the pass that reads
  them. No per-item objects, linked nodes or virtual calls.
- **Parallel by construction.** A unit of work reads shared data nobody writes and writes only its
  own arena, so units run on any thread with no locks, and output is the same at any thread count.

Put `UC_ASSERT_PLAIN_DATA(T);` after each new type that other code builds on.

A change that makes builds faster by skipping, sharing or changing what a plain compile would do
adds or updates an entry in [docs/speed-decisions.md](docs/speed-decisions.md) in the same pull
request: what it does, when it is on, how to turn it off, and its risks.

Before finishing, build and run the tests with `python build.py all` (a new
source file goes in build.py's COMPONENTS or PROGRAMS). The tests include `lint.no_heap` and `lint.plain_data`,
which reject most violations of the above. After changing `src/base`, check that
`tools/mutation/mutate_base.py` has no stale entries.

## The backend

`src/backend` makes the code of Development and Debug builds, so a wrong instruction there is a wrong program. A change to it
comes with a test in `tests/backend`, and with a run of the random programs that reach it (`tools/backend/fuzz.py`,
`tests/backend/*_fuzz.py`; [docs/backend-testing.md](docs/backend-testing.md)) when it changes an optimizer pass or register
allocation. A new CI job goes in the `needs` of "CI passed" in `.github/workflows/ci.yml`.
