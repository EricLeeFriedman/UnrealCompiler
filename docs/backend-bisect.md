# Backend bisector and fuzz loop

Our own backend makes objects that are interchangeable with LLVM's: the same symbols, calling
convention and unwind format. So when a program or a build made by our backend goes wrong, a
script can find the function by swapping backends, and nobody has to find it in a debugger. These
are the tools for that, and for finding such failures before a real build does. The reference is
usually LLVM at `-O2`. With LLVM at `-O0` as the backend under test, the tools themselves are tested.

| Tool | What it does |
|---|---|
| `tools/backend/split_module.py` | Splits one LLVM IR module into two that link in its place |
| `tools/backend/bisect_backends.py` | Narrows a failure to a module, then to a function |
| `tools/backend/hybrid.py` | An Unreal build with some modules from our backend, and the bisector on it |
| `tools/backend/fuzz.py` | Random C programs from Csmith and YARPGen through both backends |

A backend, to all three, is a command that makes an object from a module, with `{in}` and `{out}`
in it, or one of `llvm-O0`, `llvm-O1`, `llvm-O2` (clang on the module), `ours` (our code generator alone) and
`ours-opt` (with our optimizer).

## Splitting a module

```sh
python3 tools/backend/split_module.py module.ll --list
python3 tools/backend/split_module.py module.ll --functions f,g --rest rest.ll --chosen chosen.ll
python3 tools/backend/split_module.py module.ll --half 1 --rest rest.ll --chosen chosen.ll
```

The chosen functions go to one module. Everything else stays in the other: the data, the other
functions, the start-up initializers. Each declares what the other defines, so the two objects
link where the whole module's object did, and each can come from a different backend. `--half`
chooses a random half of the functions, the same half for the same seed: that is the
mixed-object test, a program with half its functions from each backend.

The text of every function is kept byte for byte, so a backend is handed what it would have been
handed in the whole module. The splitter works on the module's lines and needs no LLVM tool. It
changes only what the split forces:

- A local symbol (`internal` or `private`) that one module defines and the other uses becomes
  external, with `.ucs<tag>` added to its name. The tag is unique to the module.
- A `linkonce` or `linkonce_odr` symbol the other module uses becomes `weak` or `weak_odr`, as an
  optimizer may drop the first kind from a module that does not use it.
- Numbered symbols (`@0`) get names.
- A local function that sat in another symbol's COMDAT group leaves the group when it moves.

Some functions cannot move on their own and stay with the rest. `--list` names them with the
reason: `available_externally` functions, a function that shares its COMDAT group, one that another
symbol is an alias of, one that `blockaddress` or `llvm.used` names, and an SEH filter and the
function whose frame it reads.

A split is not the whole module in one respect: a local function made external can no longer be
changed by an optimizer to suit its callers. A fault that depends on that goes away when the module
is split, and the bisector then reports the module and says so.

## Bisecting

```sh
python3 tools/backend/bisect_backends.py --work /tmp/bisect --good llvm-O2 --bad ours \
    --runner "build/release/bin/ucc-objrun {objects}"  a.ll b.ll c.ll
```

A build with every module from the reference backend (`--good`) works, and one with every module
from the other (`--bad`) does not. The bisector builds mixtures and tests each:

1. **By module.** Each module is compiled whole by one backend or the other.
2. **By function**, in each module found. The module is split: the chosen functions for the
   suspect backend, the rest and all the data for the reference.

Both steps are delta debugging. The result is a set from which nothing can be taken without the
failure going: one function when one function is wrong, in about 2 x log2(count) tests, and two
when the failure needs both. If a module fails only as a whole, the fault is in its data or in a
function that cannot move, and the result says that.

How a mixture is tested is one of:

- `--link CMD` links `{objects}` into `{exe}`, which is run. It fails when its exit status or
  output is not the all-reference build's.
- `--runner CMD` runs `{objects}` itself and is judged the same way. This is for the object runner
  for Linux, which runs Windows objects with no linker.
- `--test CMD` is any command, given `{objects}` or `{rsp}` (a file with an object on each line).
  Exit status 0 means the mixture works, 125 that the command cannot tell, anything else or no
  end within `--timeout` that it fails. This is the form for a real build: the command links the
  objects into the build and runs whatever shows the failure.

Objects are kept under `<work>/objects` by backend and module text, so nothing is compiled twice.
The result is printed and written to `<work>/result.json`, and `<work>/repro` holds the two
modules of the final split.

## A real build

`tools/backend/hybrid.py` does the same in an Unreal build. It starts from a build of
[`full_build.py`](full-build.md#the-build-itself-windows) whose modules and objects are still on disk, and swaps
objects: our backend compiles the modules chosen, and only the links that read an object that
changed run again. The frontend does not run.

```
python tools/backend/hybrid.py set --ours 1%
python tools/backend/hybrid.py set --ours link:UnrealEditor-Core
python tools/backend/hybrid.py set --ours none
python tools/backend/hybrid.py bisect --ours 10% --check "python tools/bench/full_build.py check --engine <engine> --project <project>"
```

- **Which modules.** `all`, `none`, a share (10% includes the modules of 1%), all those of a DLL, a module's name or a file
  of them. The rest come from LLVM.
- **A failure** goes to `bisect`, with any command that shows it. It ends with the function, the two halves of its module,
  and the build as LLVM made it.
- **Nothing falls back in silence.** `set` lists each module our backend refuses and ends with status 1. Modules our
  frontend left functions out of stay with the compiler they had, and are counted.

## Fuzzing

```sh
python3 tools/backend/fuzz.py setup --tools ~/fuzz-tools
python3 tools/backend/fuzz.py run --tools ~/fuzz-tools --work /tmp/fuzz --good llvm-O2 --bad ours-opt \
    --seconds 3600 --ucc-frontend build/bin/ucc-frontend
```

`setup` fetches and builds Csmith and YARPGen at the commits pinned in `fuzz.py`. `run` makes
programs until the time or count is up, each from a seed (`--seed` is the first), so a failure is
made again from its generator and seed. Both generators make C programs with no undefined
behaviour that print a checksum of their variables.

Each program is compiled once to a module for `x86_64-pc-windows-msvc`, by clang with LLVM's
passes off, and with `--ucc-frontend` by our frontend as well, so a backend fault is not confused
with a frontend one. Each module is built by both backends, both programs run, and they must
print the same. Off Windows the modules are retargeted to the host and linked there, as the
conformance suites do; with `--runner`, or when one of the backends is `ours`, the objects are
made for Windows and run by the object runner.

| Outcome | Meaning |
|---|---|
| the same | Both programs exit 0 with the same output |
| different | They do not. The run exits 1 |
| does not end (hang) | The other program did not end in three times `--timeout`, and the same module built by the slowest backend known to be right (`--slowest`, LLVM `-O0` by default) did. The run exits 1 |
| timed out | Neither of those two programs ended in three times `--timeout` (or the backend under test is the slowest one itself). Slower code is not wrong code, so this is counted apart and is not a failure |
| fallback | The backend under test could not compile a module |
| not counted | The reference build did not compile, link, or finish in `--timeout` seconds |

From outside, a program that is slow and one that will never end look the same, and LLVM `-O0`
can take minutes over a loop `-O2` removes. The check above settles it with a third build: our
backend's code is meant to be faster than LLVM `-O0`'s, so a program that `-O0` code finishes in
the time and ours does not is a fault in ours. The backend suites need no such check: there the
candidate's program gets 180 seconds, three times the reference's limit, and "timeout" is a
failing status like any other.

A difference or a hang is saved under `<work>/failures/<generator>-<seed>-<frontend>` with the sources, the
modules and both outputs, and is bisected to a function straight away: `report.md` there names
it. `--file-issues <owner/repo>` files the first few of a run as issues labelled `backend`.
`--reduce` runs `cvise` or `creduce` on the source if one is installed, keeping only programs
that still differ and in which clang's sanitizers find no undefined behaviour. `fuzz.py check`
is the test it uses: one program from its source files, exit status 0 when the backends differ.

## Tests

- `python3 build.py test backend` runs `tests/backend/bisect_test.py`: the splitter on a module
  with every case above, and the bisector on a three-module program built by clang `-O2` and by a
  backend with one wrong instruction planted in one function (`tests/backend/planted_backend.py`).
  It must name that function. Then the fuzz loop's verdicts on a planted backend whose program
  never ends: a hang when LLVM `-O0`'s program ends, timed out when the slowest backend's does not
  end either.
- `python3 tests/backend/bisect_test.py <work> --cases tests/ir/cases` splits every recorded
  module in half and checks that the halves, at each mix of `-O0` and `-O2`, link and return what
  the whole module returns.
- CI's "Backend bisector and fuzz" job runs the second, and fuzzes LLVM `-O0` against LLVM `-O2`
  for five minutes with both generators and both frontends. No difference is allowed. The jobs "Backend code generator" and
  "Backend on optimized modules" fuzz our own backend against LLVM `-O2`, without and with its optimizer.

Fuzzing for longer than a CI job is done by hand, with the seeds and the time given: no scheduled workflow does it.
