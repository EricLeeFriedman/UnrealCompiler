# UnrealCompiler: instructions for Claude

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
- **Where there is one, there are many.** Write for the batch: functions take a `Slice` and loop
  inside; data of one kind lives in a flat array, with fields laid out for the pass that reads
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

## The `backend` branch

Work on our own backend lives on the long-lived branch `backend`: its pull requests target
`backend`, never `main`, and the branch merges to `main` once, when it is complete.

Keep `backend` current with `main`, so it has the latest frontend and test-suite fixes: merge
`main` into `backend` at least daily while backend work is under way, and before starting each
series of backend pull requests. Do it as a pull request into `backend` that is merged with a
merge commit (not squashed, and never a rebase), so the next merge from `main` stays clean. If
`main` and `backend` both changed a file, keep both sides' changes; in `.github/workflows/ci.yml`
keep every job name in the `needs` of "CI passed".
