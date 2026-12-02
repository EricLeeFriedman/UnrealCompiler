"""Start one compile directly and one through the server, and print the scheduling-related
attributes of each running clang-cl process."""
import ctypes, json, os, subprocess, sys, time
from ctypes import wintypes
REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", "..", ".."))
sys.path.insert(0, REPO + r"\tools\bench")
import quick

cap = json.load(open(REPO + r"\bench-results\quick-cache\ucc\capture.json"))
a = max(cap["sample"], key=lambda x: len(x["args"]))
REAL = r"C:\Program Files\LLVM\bin\clang-cl.exe"
SRV = REPO + r"\ucc-toolchain\bin\ucc-server.exe"
k32 = ctypes.WinDLL("kernel32", use_last_error=True)
k32.OpenProcess.restype = wintypes.HANDLE
ntdll = ctypes.WinDLL("ntdll")


def attrs(pid):
    h = k32.OpenProcess(0x1000 | 0x0400, False, pid)
    out = {"priority_class": hex(k32.GetPriorityClass(h))}
    mp = wintypes.ULONG()
    k32.GetProcessInformation.argtypes = [wintypes.HANDLE, ctypes.c_int, ctypes.c_void_p, wintypes.DWORD]
    if k32.GetProcessInformation(h, 0, ctypes.byref(mp), 4): out["memory_priority"] = mp.value  # ProcessMemoryPriority
    pt = (wintypes.ULONG * 3)()
    if k32.GetProcessInformation(h, 4, pt, 12): out["power_throttling(ver,ctl,state)"] = list(pt)  # ProcessPowerThrottling
    io = wintypes.ULONG()
    ntdll.NtQueryInformationProcess(h, 33, ctypes.byref(io), 4, None)  # ProcessIoPriority
    out["io_priority"] = io.value
    pp = wintypes.ULONG()
    ntdll.NtQueryInformationProcess(h, 18, ctypes.byref(pp), 4, None)  # ProcessPriorityClass raw
    aff, sysaff = ctypes.c_size_t(), ctypes.c_size_t()
    k32.GetProcessAffinityMask(h, ctypes.byref(aff), ctypes.byref(sysaff)); out["affinity"] = hex(aff.value)
    boost = wintypes.BOOL(); k32.GetProcessPriorityBoost(h, ctypes.byref(boost)); out["boost_disabled"] = bool(boost.value)
    k32.GetProcessMitigationPolicy.argtypes = [wintypes.HANDLE, ctypes.c_int, ctypes.c_void_p, ctypes.c_size_t]
    names = ["DEP", "ASLR", "DynamicCode", "StrictHandle", "SystemCall", "MitigationOptionsMask", "ExtensionPoint",
             "ControlFlowGuard", "Signature", "FontDisable", "ImageLoad", "SystemCallFilter", "PayloadRestriction",
             "ChildProcess", "SideChannelIsolation", "UserShadowStack", "RedirectionTrust", "UserPointerAuth", "SEHOP"]
    for i, n in enumerate(names):
        buf = (ctypes.c_ulonglong * 4)()
        if k32.GetProcessMitigationPolicy(h, i, buf, 8 if n != "MitigationOptionsMask" else 16) and any(buf):
            out[n] = [hex(x) for x in buf if x]
    k32.CloseHandle(h)
    return out


def clang_children():
    q = "Get-CimInstance Win32_Process -Filter \"Name='clang-cl.exe'\" | % { \"$($_.ProcessId) $($_.ParentProcessId)\" }"
    v = subprocess.run(["powershell", "-NoProfile", "-Command", q], capture_output=True, text=True).stdout.split()
    return list(zip(map(int, v[0::2]), map(int, v[1::2])))


class UNICODE_STRING(ctypes.Structure):
    _fields_ = [("Length", ctypes.c_ushort), ("MaximumLength", ctypes.c_ushort), ("Buffer", ctypes.c_void_p)]


def peb_strings(pid):
    """Command line, current directory and environment of a running process, read from its PEB."""
    h = k32.OpenProcess(0x0400 | 0x0010, False, pid)  # QUERY_INFORMATION | VM_READ
    pbi = (ctypes.c_void_p * 6)()
    ntdll.NtQueryInformationProcess(h, 0, pbi, ctypes.sizeof(pbi), None)
    peb = pbi[1]
    k32.ReadProcessMemory.argtypes = [wintypes.HANDLE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p]

    def read(addr, size):
        buf = ctypes.create_string_buffer(size)
        k32.ReadProcessMemory(h, ctypes.c_void_p(addr), buf, size, None)
        return buf.raw

    params = ctypes.c_void_p.from_buffer_copy(read(peb + 0x20, 8)).value
    def ustr(off):
        u = UNICODE_STRING.from_buffer_copy(read(params + off, ctypes.sizeof(UNICODE_STRING)))
        return read(u.Buffer, u.Length).decode("utf-16-le")
    cwd, cmd = ustr(0x38), ustr(0x70)
    env_ptr = ctypes.c_void_p.from_buffer_copy(read(params + 0x80, 8)).value
    env_size = ctypes.c_size_t.from_buffer_copy(read(params + 0x3F0, 8)).value
    env = read(env_ptr, env_size).decode("utf-16-le", errors="replace").split("\0")
    k32.CloseHandle(h)
    return cwd, cmd, [e for e in env if e]


quick.set_affinity(0x555)
env = {**os.environ, "UCC_REQUIRE_SERVER": "1"}
seen = {}
server = quick.start_server([SRV], [SRV, "--ping"], [SRV, "--stop"], env)
try:
    for mode, exe in (("direct", REAL), ("server", a["exe"])):
        p = subprocess.Popen(f'"{exe}" {a["args"]}', cwd=a["cwd"], env=env, stdout=subprocess.DEVNULL)
        time.sleep(1.5)
        for pid, ppid in clang_children():
            if mode == "direct" or ppid == server[0].pid:
                seen[mode] = peb_strings(pid)
        p.wait()
finally:
    quick.stop_server(server, [SRV, "--stop"])
(dc, dcmd, denv), (sc, scmd, senv) = seen["direct"], seen["server"]
print("cwd   direct:", repr(dc), "\n      server:", repr(sc))
print("cmd same:", dcmd == scmd, "| lengths", len(dcmd), len(scmd))
if dcmd != scmd:
    i = next(i for i, (x, y) in enumerate(zip(dcmd, scmd)) if x != y)
    print("  first difference at", i, repr(dcmd[max(0, i - 40):i + 80]), "\n  vs", repr(scmd[max(0, i - 40):i + 80]))
print("env only in direct:", sorted(set(denv) - set(senv)))
print("env only in server:", sorted(set(senv) - set(denv)))
print("env order same:", denv == senv, len(denv), len(senv))

