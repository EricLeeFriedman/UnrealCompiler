"""A/B one or more captured actions: direct real clang-cl vs through the shim + server.
Serial or parallel, alternating, pinned like quick mode. Reports wall and CPU per mode, and the
effective clock (cycles / CPU second) of the compiler processes, sampled while they run."""
import ctypes, json, os, statistics, subprocess, sys, threading, time
from ctypes import wintypes
REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", "..", ".."))
sys.path.insert(0, REPO + r"\tools\bench")
import quick

cap = json.load(open(REPO + r"\bench-results\quick-cache\ucc\capture.json"))
REAL = r"C:\Program Files\LLVM\bin\clang-cl.exe"
SRV = REPO + r"\ucc-toolchain\bin\ucc-server.exe"
reps = int(sys.argv[1]) if len(sys.argv) > 1 else 5
jobs = int(sys.argv[2]) if len(sys.argv) > 2 else 1
picks = [int(x) for x in sys.argv[3].split(",")] if len(sys.argv) > 3 else [0]
modes = sys.argv[4].split(",") if len(sys.argv) > 4 else ["direct", "server"]
acts = [cap["sample"][i] for i in picks]

k32 = ctypes.WinDLL("kernel32", use_last_error=True)
k32.OpenProcess.restype = wintypes.HANDLE
k32.QueryProcessCycleTime.argtypes = [wintypes.HANDLE, ctypes.POINTER(ctypes.c_ulonglong)]
k32.GetProcessTimes.argtypes = [wintypes.HANDLE] + [ctypes.POINTER(wintypes.FILETIME)] * 4


def clang_pids():
    out = subprocess.run(["powershell", "-NoProfile", "-Command",
                          "Get-CimInstance Win32_Process -Filter \"Name='clang-cl.exe'\" | % { \"$($_.ProcessId) $($_.ParentProcessId)\" }"],
                         capture_output=True, text=True).stdout.split()
    return [int(x) for x in out[0::2]]


samples = []


def child_cpu():
    out = subprocess.run([SRV, "--stats"], capture_output=True, text=True).stdout
    return int(dict(l.split("=", 1) for l in out.split())["child_cpu_ms_total"]) / 1000


def proc_cpu(pid):
    h = k32.OpenProcess(0x1000, False, pid)
    t = [wintypes.FILETIME() for _ in range(4)]
    k32.GetProcessTimes(h, *[ctypes.byref(x) for x in t])
    k32.CloseHandle(h)
    return sum(((x.dwHighDateTime << 32) | x.dwLowDateTime) for x in t[2:]) / 1e7


def sampler(stop):
    """Every ~0.5 s, cycles and CPU time of every clang-cl process; deltas give effective GHz."""
    prev = {}
    while not stop.is_set():
        for pid in clang_pids():
            h = k32.OpenProcess(0x1000, False, pid)  # PROCESS_QUERY_LIMITED_INFORMATION
            if not h:
                continue
            cyc = ctypes.c_ulonglong()
            t = [wintypes.FILETIME() for _ in range(4)]
            if k32.QueryProcessCycleTime(h, ctypes.byref(cyc)) and k32.GetProcessTimes(h, *[ctypes.byref(x) for x in t]):
                cpu = sum(((x.dwHighDateTime << 32) | x.dwLowDateTime) for x in t[2:]) / 1e7
                if pid in prev:
                    dc, dt = cyc.value - prev[pid][0], cpu - prev[pid][1]
                    if dt > 0.2:
                        samples.append(dc / dt / 1e9)
                prev[pid] = (cyc.value, cpu)
            k32.CloseHandle(h)
        time.sleep(0.5)


_orig_run_action = quick.run_action
DELAY = [0.0]


def _delayed(action, env):
    if DELAY[0]:
        time.sleep(DELAY[0])
    return _orig_run_action(action, env)


quick.run_action = _delayed

FAULTS = [[0, 0, 0]]


class _Acct(ctypes.Structure):
    _fields_ = [("user", ctypes.c_longlong), ("kernel", ctypes.c_longlong), ("pu", ctypes.c_longlong),
                ("pk", ctypes.c_longlong), ("faults", wintypes.DWORD), ("procs", wintypes.DWORD),
                ("active", wintypes.DWORD), ("term", wintypes.DWORD)]


def job_faults(job):
    k32.QueryInformationJobObject.argtypes = [wintypes.HANDLE, ctypes.c_int, ctypes.c_void_p, wintypes.DWORD, ctypes.c_void_p]
    info = _Acct()
    k32.QueryInformationJobObject(job, 1, ctypes.byref(info), ctypes.sizeof(info), None)
    return info.faults, info.user / 1e7, info.kernel / 1e7


_orig_job_cpu_seconds = quick.job_cpu_seconds


def _job_cpu_seconds(job):
    if job is not None:
        FAULTS[0] = [x + y for x, y in zip(FAULTS[0], job_faults(job))]
    return _orig_job_cpu_seconds(job)


quick.job_cpu_seconds = _job_cpu_seconds

# direct_shared: every compile goes into one long-lived job, as the server's children do.
k32.CreateJobObjectW.restype = wintypes.HANDLE
SHARED = [None]
_orig_start = quick.start_in_job


def _start(command, cwd, env, output=subprocess.PIPE):
    if SHARED[0] is None:
        return _orig_start(command, cwd, env, output)
    k32.AssignProcessToJobObject.argtypes = [wintypes.HANDLE, wintypes.HANDLE]
    nt = ctypes.WinDLL("ntdll"); nt.NtResumeProcess.argtypes = [wintypes.HANDLE]
    p = subprocess.Popen(command, cwd=cwd, env=env, stdout=output, stderr=subprocess.STDOUT, creationflags=0x4)
    k32.AssignProcessToJobObject(SHARED[0], int(p._handle))
    nt.NtResumeProcess(int(p._handle))
    return p, None


quick.start_in_job = _start
quick.set_affinity(int(os.environ.get("AB_MASK", "0xFFF"), 16))
env = {**os.environ, "UCC_REQUIRE_SERVER": "1"}
server = quick.start_server([SRV], [SRV, "--ping"], [SRV, "--stop"], env)
res = {m: {"wall": [], "cpu": [], "ghz": []} for m in modes}
try:
    for r in range(reps + 1):
        for mode in modes:
            batch = [dict(a, exe=REAL) if mode.startswith("direct") else a for a in acts]
            # direct_nw: like the server's children, no console (CREATE_NO_WINDOW).
            quick.CREATE_SUSPENDED = 0x4 | (0x08000000 if mode == "direct_nw" else 0)
            DELAY[0] = 0.05 if mode == "direct_delay" else 0.0
            if mode == "direct_shared":
                SHARED[0] = k32.CreateJobObjectW(None, None)
            elif mode != "direct_shared":
                SHARED[0] = None
            quick.delete_outputs(batch)
            samples.clear()
            stop = threading.Event()
            th = threading.Thread(target=sampler if not os.environ.get("AB_NOSAMPLE") else (lambda s: None), args=(stop,))
            th.start()
            sp0 = proc_cpu(server[0].pid); cc0 = child_cpu()
            FAULTS[0] = [0, 0, 0]; sf0 = job_faults(server[1])
            benv = {**env, "UCC_EXP": mode[len("server"):] or "0"} if mode.startswith("server") else env
            b = quick.run_batch(batch, benv, jobs, server if mode.startswith("server") else None)
            stop.set(); th.join()
            if mode == "direct_shared":
                b["cpu_s"] = quick.job_cpu_total(SHARED[0])
            print(f"   page faults: per-action jobs {FAULTS[0]}, server job {[round(x - y, 2) for x, y in zip(job_faults(server[1]), sf0)]} (faults, user s, kernel s)")
            print(f"   server process own CPU {proc_cpu(server[0].pid) - sp0:.3f}, clang-cl processes {child_cpu() - cc0:.3f}, shims {sum(x['cpu_s'] for x in b['results']) if mode.startswith('server') else 0:.3f}", flush=True)
            if b["failed"]:
                print("FAILED", mode, [x["output"][-500:] for x in b["results"] if x["exit_code"]])
                raise SystemExit(1)
            ghz = statistics.median(samples) if samples else 0
            print(f"rep {r} {mode:7s} wall {b['wall_s']:8.3f} cpu {b['cpu_s']:8.3f} ghz {ghz:.2f}", flush=True)
            if r:
                res[mode]["wall"].append(b["wall_s"]); res[mode]["cpu"].append(b["cpu_s"]); res[mode]["ghz"].append(ghz)
finally:
    quick.stop_server(server, [SRV, "--stop"])
for m, d in res.items():
    print(m, {k: round(statistics.fmean(v), 3) for k, v in d.items()})



