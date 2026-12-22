#!/usr/bin/env python3
"""The x64 encoder against LLVM: every instruction form the code generator writes, as bytes
(tests/backend/encoder_forms.cpp), disassembled by llvm-mc. The text must be the instruction meant,
operand for operand. And the assembler of inline assembly in the same way: each line of asm_forms.txt.

    encoder_test.py <encoder_forms>

llvm-mc is of LLVM 20 or later: $UCC_LLVM_MC, ~/llvm20/bin/llvm-mc, or llvm-mc-20 or llvm-mc on PATH;
without one the test is skipped.
"""
import concurrent.futures
import os
import re
import shutil
import subprocess
import sys


def find_llvm_mc():
    for name in (os.environ.get("UCC_LLVM_MC"), os.path.expanduser("~/llvm20/bin/llvm-mc"), "llvm-mc-20", "llvm-mc"):
        found = name and shutil.which(name)
        if not found:
            continue
        version = re.search(r"LLVM version (\d+)", subprocess.run([found, "--version"], capture_output=True, encoding="utf-8").stdout)
        if version and int(version.group(1)) >= 20:
            return found
    return None


def disassemble(llvm_mc, lines):
    """What llvm-mc reads in each line of bytes; None when it is not one instruction."""
    r = subprocess.run([llvm_mc, "--disassemble", "--triple=x86_64-pc-windows-msvc", "--mattr=+sse4.2,+aes,+sha,+waitpkg,+lzcnt,+bmi,+crc32,+popcnt,+cx16,+pclmul,+f16c,+adx,+movbe,+rdrnd,+rdseed,+fsgsbase,+clflushopt,"
                        "+clwb,+xsaveopt,+rtm,+serialize,+prfchw",
                        "--output-asm-variant=1"], input="\n".join(lines) + "\n", capture_output=True, encoding="utf-8")
    # (It prints the prefix `lock` on a line of its own.)
    text = [normal(line) for line in r.stdout.replace("\tlock\n", "\tlock ").splitlines() if line.strip() and not line.strip().startswith(".")]
    if r.returncode != 0 or r.stderr or len(text) != len(lines):
        if len(lines) == 1:
            return [None]
        middle = len(lines) // 2
        return disassemble(llvm_mc, lines[:middle]) + disassemble(llvm_mc, lines[middle:])
    return text


def normal(line):
    return " ".join(line.split("#")[0].split())


def same(meant, got):
    """In some instructions of 16 and 32 bits LLVM writes a negative immediate as an unsigned number."""
    if meant == got:
        return True
    m = re.fullmatch(r"(.*), -(\d+)", meant)
    if not m:
        return False
    operand = meant.split(" ", 1)[1]
    if re.match(r"word ptr|([abcd]x|[sd]i|[sb]p|r\d+w),", operand):
        bits = 16
    elif re.match(r"dword ptr|(e[abcd]x|e[sd]i|e[sb]p|r\d+d),", operand):
        bits = 32
    else:
        return False
    return got == f"{m.group(1)}, {2 ** bits - int(m.group(2))}"


def main():
    llvm_mc = find_llvm_mc()
    if not llvm_mc and os.environ.get("UCC_LLVM_MC"):
        print("$UCC_LLVM_MC is not an llvm-mc of LLVM 20 or later")
        return 1
    if not llvm_mc:
        print("SKIPPED: no llvm-mc of LLVM 20 or later")
        return 0
    forms = []
    for more in ([], [os.path.join(os.path.dirname(os.path.abspath(__file__)), "asm_forms.txt")]):
        r = subprocess.run([sys.argv[1], *more], capture_output=True, encoding="utf-8")
        if r.returncode != 0:
            print(f"{sys.argv[1]} {' '.join(more)} failed: {r.stderr}")
            return 1
        forms += [line.split("\t") for line in r.stdout.splitlines()]
    size = 20000
    chunks = [forms[i:i + size] for i in range(0, len(forms), size)]
    with concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as pool:
        texts = [t for part in pool.map(lambda chunk: disassemble(llvm_mc, [b for b, _ in chunk]), chunks) for t in part]
    wrong = [(b, meant, got) for (b, meant), got in zip(forms, texts) if not same(meant, got)]
    for b, meant, got in wrong[:40]:
        print(f"{b}\n    meant: {meant}\n    LLVM:  {got}")
    print(f"{len(forms) - len(wrong)} of {len(forms)} instructions are what they should be")
    return 1 if wrong or not forms else 0


if __name__ == "__main__":
    sys.exit(main())
