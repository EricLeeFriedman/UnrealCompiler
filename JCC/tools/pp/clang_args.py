"""Turns a captured clang-cl compile into the command line that only preprocesses it."""
import os


def split_command_line(text):
    """Splits a response file or command line the way clang-cl does: white space separates,
    double quotes group, and a backslash only escapes a quote or a backslash before a quote."""
    args, current, quoted, started, i = [], "", False, False, 0
    while i < len(text):
        ch = text[i]
        if ch == "\\":
            j = i
            while j < len(text) and text[j] == "\\":
                j += 1
            count = j - i
            if j < len(text) and text[j] == '"':
                current += "\\" * (count // 2)
                if count % 2:
                    current += '"'
                    j += 1
                i = j
            else:
                current += "\\" * count
                i = j
            started = True
            continue
        if ch == '"':
            quoted = not quoted
            started = True
        elif ch.isspace() and not quoted:
            if started:
                args.append(current)
            current, started = "", False
        else:
            current += ch
            started = True
        i += 1
    if started:
        args.append(current)
    return args


def expand_response_files(args, cwd):
    out = []
    for arg in args:
        if arg.startswith("@"):
            path = os.path.join(cwd, arg[1:])
            text = open(path, encoding="utf-8-sig", errors="replace").read()
            out += expand_response_files(split_command_line(text), cwd)
        else:
            out.append(arg)
    return out


def preprocess_only(args):
    """Drops what belongs to code generation, outputs and precompiled headers, so the forced
    includes are read as text and the command can run with -E."""
    out, i = [], 0
    while i < len(args):
        arg = args[i]
        low = arg.lower()
        if arg in ("/c", "-c", "/Brepro", "/nologo"):
            pass
        elif arg.startswith(("/Fo", "-Fo", "/Fp", "-Fp", "/Yu", "-Yu", "/Yc", "-Yc", "/Yl", "-Yl", "/Fd", "-Fd")):
            pass
        elif arg.replace("-clang:", "/clang:", 1) in ("/clang:-MD", "/clang:-MMD", "/clang:-fpch-debuginfo") or \
                arg.startswith(("/clang:-MF", "-clang:-MF", "/clang:-MT", "-clang:-MT")):
            pass
        elif arg == "-Xclang" and i + 1 < len(args) and args[i + 1] in (
                "-fno-pch-timestamp", "-fvalidate-ast-input-files-content", "-gcodeview-ghash"):
            i += 1
        elif low.startswith("/sourcedependencies"):
            pass
        else:
            out.append(arg)
        i += 1
    return out


def flatten(args_text, cwd):
    return preprocess_only(expand_response_files(split_command_line(args_text), cwd))
