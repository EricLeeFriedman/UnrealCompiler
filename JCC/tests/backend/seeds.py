"""The options and the loop that the fuzzers of random programs by seed share (ir_fuzz.py, loop_fuzz.py, seh_fuzz.py)."""
import argparse
import concurrent.futures
import os
import time


def options(description, end, work):
    """The parser of a fuzzer's command line, with the options they all have. Without --seeds, it runs seeds 1 to `end`, `end` not included."""
    p = argparse.ArgumentParser(description=description, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("backend")
    p.add_argument("objrun")
    p.add_argument("--seeds", type=int, nargs=2, default=(1, end), metavar=("A", "B"))
    p.add_argument("--seconds", type=float, default=0, help="go on past B for so long")
    p.add_argument("-j", type=int, default=os.cpu_count())
    p.add_argument("--clang", default="clang")
    p.add_argument("--work", default=work)
    return p


def run(args, check):
    """Runs check(args, seed), which gives (verdict, why), for each seed, several at a time. Prints each verdict but "same", and
    the count of each at the end. Gives the counts: which of them are a failure is each fuzzer's own to say."""
    counts, seed, end, deadline = {}, args.seeds[0], args.seeds[1], time.monotonic() + args.seconds
    with concurrent.futures.ThreadPoolExecutor(args.j) as pool:
        while seed < end or time.monotonic() < deadline:
            some = range(seed, seed + 8 * args.j if args.seconds else min(end, seed + 8 * args.j))
            for s, (verdict, why) in zip(some, pool.map(lambda s: check(args, s), some)):
                counts[verdict] = counts.get(verdict, 0) + 1
                if verdict != "same":
                    print(f"seed {s}: {verdict}: {why}".rstrip(), flush=True)
            seed = some.stop
    print(f"seeds {args.seeds[0]} to {seed - 1}: " + ", ".join(f"{n} {v}" for v, n in sorted(counts.items())))
    return counts
