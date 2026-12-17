# Editor speed: the code-quality target

Our backend may make code that runs slower than LLVM's, in exchange for compiling it much faster.
This page says how much slower is allowed, on what, and how it is measured.

## The target

On the workload below, the game thread's time per frame in a build from our backend is at most
**1.25 times** that of the same build from LLVM `-O2`. The figure is a starting one: it lets the
first cutover ship with a small optimizer, and it is looked at again once the workload has
numbers for LLVM `-O0`, `-O1` and `-O2`.

## The workload

Epic's City Sample: a city with Mass AI crowds and traffic, which keeps the game thread busy with
the kind of code a game spends its time in (entity processing, animation, navigation, physics).
A map from a real-world project may be added beside it later.

The checks the editor already passes cannot set this target: start-up and the automation tests
take the same time at `-O1` and `-O2`, and an empty level ticks 10% slower at `-O1`. A workload
counts only if it tells optimization levels apart, so before its numbers are used it has to
separate LLVM `-O1` from LLVM `-O2` by more than its own run-to-run noise.

## The measurement

`tools/backend/editor_speed.py` runs the workload and compares builds. A run is started with a
fixed time step (`-benchmark -deterministic -fps=30`), so every build simulates the same frames,
and with Unreal's CSV profiler recording 3,600 frames (`-csvCaptureFrames`). The first 600 frames
are warm-up and are not counted. A build's time is the median `GameThreadTime` of each run,
averaged over two runs; noise is how far apart the two runs' medians are.

```
# Once for each build (msvc, llvm-O2, ours; llvm-O0 and llvm-O1 when calibrating):
python tools/backend/editor_speed.py run --label llvm-O2 --exe <the build's executable> \
    --csv-dir <project>/Saved/Profiling/CSV --out results -- <project> <map> -game

# Is the workload a measure at all?
python tools/backend/editor_speed.py compare results --reference llvm-O2 --separates llvm-O1

# Does our backend meet the target?
python tools/backend/editor_speed.py compare results --reference llvm-O2 --candidate ours
```

`compare` prints a table of each build's median and 95th percentile against the reference, and
exits with 1 if a check fails. It reads only the recorded files (`results/<build>/run-<n>.csv`),
so they can be compared again on any machine. The tests are `tools/backend/test_editor_speed.py`.

## Not measured yet

No numbers are recorded here yet: the sample has to be set up first. When it is, check these on
the first run, as they are written from the engine's documentation and not from a run:

- that the arguments above start the map and that the run ends by itself after the recorded
  frames (`-csvExitOnCompletion`); `--timeout` stops a run that does not;
- that the crowd and traffic are the same from run to run with the fixed time step;
- that 600 frames of warm-up are past the streaming-in at the start.
