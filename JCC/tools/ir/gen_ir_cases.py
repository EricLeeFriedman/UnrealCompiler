#!/usr/bin/env python3
r"""Records the LLVM module generated for each case in tests/ir/cases: <name>.case gets <name>.ll.

    python tools/ir/gen_ir_cases.py --jcc-frontend build/release/bin/jcc-frontend.exe [--only <name>]

A case is a file of its own, so that changes adding cases at the same time do not conflict. Only
modules that changed are written. --only checks just the cases whose file name has that in it.

Every case defines `int run()`. It is checked by running it: clang compiles the case itself
and a main that prints what run() returns, and that is what the answer should be. Then
`jcc-frontend --ir` writes the case's module, clang compiles that module in place of the case,
once without optimization and once with (-O2), and both programs must print the same number.
So what is recorded is IR that LLVM accepts and that computes what clang's own does.

Running a case does not show that its functions could be called from code clang compiled,
since both sides of every call are ours. So each function's signature is also compared with
the one in clang's own IR for the case (`-emit-llvm`): the machine type of the result and of
each parameter, and which parameter is the pointer a result is returned through.

The module is then written beside the case, and the unit test (sema.unit), which needs no
clang, requires the same module.

A case that uses what another DLL defines ("__declspec(dllimport)") has it defined in
<name>.exports, C++ that clang compiles and links with both programs (there is no DLL: the linker
finds the imported names there).

A function that is not generated is a failure, except in a case whose name starts with
"not_generated": those record what is left out and why.

A case whose name ends in "_in_c" is C, not C++ (main.c, as clang-cl compiles a .c file), and
defines `int run(void)`. One whose name ends in "_in_cpp23" is C++23 (main23.cpp), for what
C++20 does not have: "m[i, j]", and one in "_in_cpp17" is C++17 (main17.cpp), for what C++20 changed:
no "a == b" is taken as "b == a" there.

Off Windows (a Linux cloud container, say) both programs are built for the host instead: see
retarget(). The modules jcc-frontend writes are the same on every host, so the files written are too.
A few cases cannot match there (HOST_DIFFERENCES, and more with a clang other than the pinned
20: OTHER_CLANG_DIFFERENCES); Windows still checks those in full.

    python3 tools/ir/gen_ir_cases.py --jcc-frontend build/release/bin/jcc-frontend --clang <llvm 20>/bin/clang++
"""
import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))

DRIVER = '#include <stdio.h>\nint run();\nint main() { printf("%d\\n", run()); return 0; }\n'

# Elsewhere than Windows there is no Windows C runtime to link with or run against, so a module
# for x86_64-pc-windows-msvc (clang's for the case, and ours) is retargeted to the host and linked
# with a native driver and these few Windows runtime names. Every function the program calls is
# in the module or here, so it calls them all the same way and still computes what it computed
# on Windows. Signatures and linkage are compared on the Windows modules as before.
HOST_TRIPLE = "x86_64-pc-linux-gnu"


# Cases that cannot match off Windows, and why. Their failures are printed but not counted, so
# the modules can still be written there; Windows still checks them in full.
HOST_DIFFERENCES = {
    "static_inline_members_in_the_order_they_start": "only for Windows does clang start the members of an integer type first",
    "closures_holding_what_constructor_templates_take": "catching needs the Windows runtime",
    "thrown_local_variables_are_moved": "catching needs the Windows runtime",
    "addresses_in_a_function_that_handles_exceptions_are_formed_in_the_entry_block": "catching needs the Windows runtime",
    "static_member_of_a_dllimport_class_template_instance_is_not_defined": "the host has no dllimport",
    "variadic_function_definitions_with_va_start": "a Windows va_list is not the host's",
    "objects_passed_through_the_arguments_of_a_variadic_function": "a Windows va_list is not the host's",
    "variadic_arguments_read_by_va_arg_and_copied_by_va_copy": "a Windows va_list is not the host's",
    "pragmas_that_tell_the_linker": "linker directives for link.exe",
    "initializer_lists_held_by_thread_local_variables_are_each_thread_s": "linker directives for link.exe",
    "inline_variables_made_when_the_program_starts": "start-up order differs on ELF",
    "throw_the_object_made_here_and_the_tables_that_say_what_may_catch_it": "throwing needs the Windows runtime",
    "handlers_of_pointers_to_functions_and_of_arrays": "catching needs the Windows runtime",
    "handlers_of_references_to_arrays_take_no_const_pointer": "catching needs the Windows runtime",
    "try_and_catch_by_type_reference_value_and_anything": "catching needs the Windows runtime",
    "a_try_in_a_handler_and_a_try_in_a_try_block": "catching needs the Windows runtime",
    "thrown_class_pointers_virtual_bases_and_function_try_blocks": "catching needs the Windows runtime",
    "a_binding_copies_an_array_of_objects_with_destructors": "catching needs the Windows runtime",
    "a_thrown_enum_is_named_as_msvc_names_it": "catching needs the Windows runtime",
    "a_destructor_that_may_throw_destroys_the_rest": "catching needs the Windows runtime",
    "an_array_filled_past_its_list_ends_as_one_array_when_a_constructor_throws": "catching needs the Windows runtime",
    "a_function_try_block_of_a_destructor": "catching needs the Windows runtime",
    "a_constructor_that_throws_frees_with_the_size": "catching needs the Windows runtime",
    "a_template_placement_delete_frees_when_a_constructor_throws": "catching needs the Windows runtime",
    "destructors_nobody_wrote_and_virtual_bases_when_one_throws": "catching needs the Windows runtime",
    "destructors_run_as_an_exception_passes": "catching needs the Windows runtime",
    "leaving_a_handler_ends_the_exception_before_what_was_alive_around_it": "catching needs the Windows runtime",
    "exceptions_of_destructors_go_on_from_around_the_try_that_is_left": "catching needs the Windows runtime",
    "a_static_variable_made_beside_a_structured_try": "structured exceptions are Windows'",
    "finally_blocks_and_the_exception_code": "structured exceptions are Windows'",
    "finally_blocks_in_lambdas_nests_and_templates": "structured exceptions are Windows'",
    "what_leaves_a_function_declared_not_to_throw_calls_terminate": "catching needs the Windows runtime",
    "a_base_that_is_ambiguous_or_not_public_catches_nothing": "catching needs the Windows runtime",
    "an_exception_out_of_a_coroutines_body_goes_to_its_promise": "catching needs the Windows runtime",
    "a_coroutine_that_throws_before_its_body_destroys_what_it_made": "catching needs the Windows runtime",
    "an_exception_that_leaves_a_coroutines_body_destroys_each_object_once": "catching needs the Windows runtime",
    "a_throwing_aggregate_destroys_its_lists_elements_and_members_in_order": "catching needs the Windows runtime",
    "an_exception_while_a_constructor_is_inherited_destroys_what_is_made": "catching needs the Windows runtime",
    "jumps_on_a_condition_out_of_handlers": "catching needs the Windows runtime",
    "what_is_partly_made_is_destroyed_when_a_constructor_throws": "catching needs the Windows runtime",
    "memory_and_static_variables_are_given_back_when_a_constructor_throws": "catching needs the Windows runtime",
    "elements_of_a_static_list_are_destroyed_when_a_later_one_throws": "catching needs the Windows runtime",
    "constructor_handlers_and_c_functions_that_may_throw": "catching needs the Windows runtime",
    "virtual_bases_are_ended_when_a_constructor_throws": "catching needs the Windows runtime",
    "new_and_delete_told_the_alignment": "catching needs the Windows runtime",
    "objects_by_value_given_to_a_placement_delete": "catching needs the Windows runtime",
    "operator_delete_after_a_throw": "catching needs the Windows runtime",
    "arrays_and_calls_by_the_programs_own_operator_new": "catching needs the Windows runtime",
    "lambda_call_in_try_may_throw": "catching needs the Windows runtime",
    "a_throwing_arm_beside_a_class_object_or_in_parentheses": "catching needs the Windows runtime",
    "temporaries_of_an_arrays_elements_end_before_the_elements_made_when_a_later_one_throws": "catching needs the Windows runtime",
    "initializer_list_elements_end_as_one_array_and_rows_without_braces_when_thrown": "catching needs the Windows runtime",
    "a_conditional_with_a_bool_arm_that_throws_has_its_other_arm_s_value": "catching needs the Windows runtime",
    "structured_exceptions_caught_by_filters": "structured exceptions need the Windows runtime",
    "a_filter_that_names_variables_of_its_function": "structured exceptions need the Windows runtime",
    "finally_blocks_run_on_every_way_out": "structured exceptions need the Windows runtime",
    "try_blocks_in_members_templates_lambdas_and_overloads": "structured exceptions need the Windows runtime",
    "dynamic_cast_down_and_across_with_type_information": "dynamic_cast needs the Windows runtime",
    "typeid_of_expressions_with_type_information": "typeid needs the Windows runtime",
    "a_dynamic_cast_of_a_reference_that_fails_is_caught": "dynamic_cast needs the Windows runtime",
    "a_cast_across_to_a_virtual_base_of_a_private_one": "dynamic_cast needs the Windows runtime",
    "a_thrown_objects_base_with_a_protected_defaulted_copy": "throwing needs the Windows runtime",
    "a_thrown_object_with_a_virtual_base_is_destroyed_whole": "catching needs the Windows runtime",
    "typeid_and_dynamic_cast_of_a_class_whose_table_is_in_a_virtual_base": "typeid and dynamic_cast need the Windows runtime",
    "template_constructor_in_copy_braces_and_catch_by_value": "catching needs the Windows runtime",
    "closures_and_classes_derived_from_them_thrown": "catching needs the Windows runtime",
}
# And with a clang other than the pinned 20 (Ubuntu's 18, say), these too.
OTHER_CLANG_DIFFERENCES = {
    "functions_that_return_auto": "clang 18 mangles a deduced result differently",
    "auto_ref_return_plain_function": "clang 18 mangles a deduced result differently",
    "deduced_results_of_plain_and_member_functions": "clang 18 mangles a deduced result differently",
    "linkage_of_exported_selectany_forceinline_and_friend_functions": "clang 18 mangles a deduced result differently",
    "written_arguments_for_a_pack_followed_by_a_deduced_pack": "clang 18 returns a small class differently",
    "empty_pack_temporary_construct": "clang 18 returns an empty class differently",
    "function_names_as_strings": "clang 18 spells __FUNCTION__ differently",
    "function_names_inside_lambdas": "clang 18 spells __FUNCTION__ differently",
    "pointers_to_member_functions": "clang 18 at -O2",
    "member_function_pointers_of_classes_with_several_bases": "clang 18 at -O2",
    "a_list_constructor_takes_one_object_of_its_own_class_first": "clang 18 copies the object: it does not have CWG 2137",
    "this_in_a_closure_beside_calls_in_dependent_bases": "clang 18 captures \"this\" after the arguments",
    "overloads_for_pointers_arrays_and_functions": "clang 18 orders templates with \"noexcept(Z)\" differently",
    "the_traits_of_unions_and_classes_whose_members_are_not_made_ended_or_assigned": "clang 18 asks a union's members for constexpr destructors",
}


def host_name(windows_name):
    # ELF linkers read "name@version" in a symbol, so the '@' inside Windows names becomes '.'.
    return windows_name.replace("@", ".")


HOST_DRIVER = '#include <stdio.h>\nint run() __asm__("' + host_name("?run@@YAHXZ") + '");\nint main() { printf("%d\\n", run()); return 0; }\n'
# (A C case's run() has C's name.)
DRIVER_C = '#include <stdio.h>\nextern "C" int run();\nint main() { printf("%d\\n", run()); return 0; }\n'
HOST_DRIVER_C = DRIVER_C


def cpp_standard(source):
    """C++23 for a case named "..._in_cpp23" (written as main23.cpp), C++17 for "..._in_cpp17" (main17.cpp), else C++20."""
    return "-std=c++23" if source.endswith("23.cpp") else "-std=c++17" if source.endswith("17.cpp") else "-std=c++20"


def main_file_of(name):
    """What the source of the case `name` is written as."""
    for ending, main_file in (("_in_c", "main.c"), ("_in_cpp23", "main23.cpp"), ("_in_cpp17", "main17.cpp")):
        if name.endswith(ending):
            return main_file
    return "main.cpp"


def predefines_of(name):
    """The predefined macros our compiler is given for the case `name`: the one it knows C++17 or C++23 by, and __cplusplus as cl.exe and
    clang-cl have it in each C++ where /Zc:__cplusplus is not given."""
    if main_file_of(name).endswith(".c"):
        return ""
    language = "201703L" if name.endswith("_in_cpp17") else "202302L" if name.endswith("_in_cpp23") else "202002L"
    return f"#define __cplusplus 199711L\n#define _MSVC_LANG {language}\n"


def language(source):
    """clang's flags for `source`: C for a .c file, else C++20 (C++23 for main23.cpp, C++17 for main17.cpp). (clang++ takes a .c file as C++
    unless told; "-x none" after it puts the files that follow back to their own. C89's implicit
    declarations and implicit int, and a "return;" in a function that returns a value, errors in
    clang since 16, stay warnings, as clang-cl has them for a .c file.)"""
    return ["-x", "c", "-std=gnu17", "-Wno-error=implicit-function-declaration", "-Wno-error=implicit-int", "-Wno-error=return-mismatch", "-Wno-error=return-type", source, "-x", "none"] if source.endswith(".c") else [cpp_standard(source), source]
HOST_RUNTIME = r"""#include <stdlib.h>
extern "C" {
int _fltused;
void* uc_type_info_vtable[2] __asm__("??_7type_info@@6B@");
#define UC_SHIM(ret, name, mangled, params, body) ret name params __asm__(mangled); ret name params body
UC_SHIM(void*, uc_new, "??2@YAPEAX_K@Z", (unsigned long long n), { return malloc(n ? n : 1); })
UC_SHIM(void*, uc_new_array, "??_U@YAPEAX_K@Z", (unsigned long long n), { return malloc(n ? n : 1); })
UC_SHIM(void, uc_delete, "??3@YAXPEAX@Z", (void* p), { free(p); })
UC_SHIM(void, uc_delete_sized, "??3@YAXPEAX_K@Z", (void* p, unsigned long long n), { (void)n; free(p); })
UC_SHIM(void, uc_delete_array, "??_V@YAXPEAX@Z", (void* p), { free(p); })
UC_SHIM(void, uc_delete_array_sized, "??_V@YAXPEAX_K@Z", (void* p, unsigned long long n), { (void)n; free(p); })
static void* uc_aligned(unsigned long long n, unsigned long long a) { return aligned_alloc(a, (n + a - 1) / a * a); }
UC_SHIM(void*, uc_new_aligned, "??2@YAPEAX_KW4align_val_t@std@@@Z", (unsigned long long n, unsigned long long a), { return uc_aligned(n, a); })
UC_SHIM(void*, uc_new_array_aligned, "??_U@YAPEAX_KW4align_val_t@std@@@Z", (unsigned long long n, unsigned long long a), { return uc_aligned(n, a); })
UC_SHIM(void, uc_delete_aligned, "??3@YAXPEAXW4align_val_t@std@@@Z", (void* p, unsigned long long a), { (void)a; free(p); })
UC_SHIM(void, uc_delete_sized_aligned, "??3@YAXPEAX_KW4align_val_t@std@@@Z", (void* p, unsigned long long n, unsigned long long a), { (void)n; (void)a; free(p); })
UC_SHIM(void, uc_delete_array_aligned, "??_V@YAXPEAXW4align_val_t@std@@@Z", (void* p, unsigned long long a), { (void)a; free(p); })
UC_SHIM(void, uc_delete_array_sized_aligned, "??_V@YAXPEAX_KW4align_val_t@std@@@Z", (void* p, unsigned long long n, unsigned long long a), { (void)n; (void)a; free(p); })
void _purecall(void) { abort(); }
void __std_terminate(void) { abort(); }
// Function-local statics, as the Windows runtime guards them (one thread here).
static int uc_global_epoch = -2147483647 - 1;
thread_local int _Init_thread_epoch = -2147483647 - 1;
void _Init_thread_header(int* guard) { if (*guard == 0) *guard = -1; else _Init_thread_epoch = uc_global_epoch; }
void _Init_thread_footer(int* guard) { *guard = ++uc_global_epoch; _Init_thread_epoch = uc_global_epoch; }
void _Init_thread_abort(int* guard) { *guard = 0; }
int __tlregdtor(void (*destructor)(void)) { return atexit(destructor); }
// A thread's thread_local objects made late, as clang-cl tests before using a class template's (one thread here, whose are made).
thread_local char __tls_guard = 1;
void __dyn_tls_on_demand_init(void) {}
}
"""
HOST_RUNTIME = re.sub(r'"(\?\?[^"]*)"', lambda m: '"' + host_name(m.group(1)) + '"', HOST_RUNTIME)


def read_cases(folder, only):
    """tests/ir/cases: each case is <name>.case, and the module recorded for it <name>.ll."""
    cases = []
    for file in sorted(os.listdir(folder)):
        if not file.endswith(".case") or (only and not any(o in file for o in only)):
            continue
        name = file[:-5]
        recorded = os.path.join(folder, name + ".ll")
        other = os.path.join(folder, name + ".exports")
        cases.append({"name": name, "text": open(os.path.join(folder, file), encoding="utf-8").read(),
                      "dll": open(other, encoding="utf-8").read() if os.path.exists(other) else None,
                      "recorded": open(recorded, encoding="utf-8").read() if os.path.exists(recorded) else None})
    return cases


DEFINE = re.compile(r'^define\s+(.*?)@"?([^"(]+)"?\((.*)\)[^)]*\{\s*$')
MACHINE_TYPE = re.compile(r"(?:hva$)|^(ptr|void|float|double|i\d+)$")


HVA = re.compile(r"%(?:struct|class|union)\.[\w.:]+(?= inreg| @|\s*$)|\{ (?:float|double|<[^>]+>)(?:, (?:float|double|<[^>]+>))* \}(?= inreg| @|\s*$)")


def symbol(name):
    """clang writes the name of an extern "C" __vectorcall function out in full, "\\01f@@24"; ours is
    "f", and LLVM adds the rest to it in the object file."""
    return re.sub(r"^(?:\\01|\x01)([^?].*)@@\d+$", r"\1", name)


def signatures(text):
    """Each defined function's name to its shape: the result's machine type, then each
    parameter's, "sret" for the pointer a result is returned through."""
    found = {}
    for line in text.split("\n"):
        m = DEFINE.match(line)
        if not m:
            continue
        before, name, params = m.groups()
        if "x86_vectorcallcc" in before:
            # (A homogeneous aggregate is a struct, clang's named and ours not. An array is no such thing to the backend.)
            before = HVA.sub("hva", before)
            params = HVA.sub("hva", params)
        result = [word for word in before.split() if MACHINE_TYPE.match(word)]
        shape = [result[-1] if result else "?"]
        depth = 0
        current = ""
        pieces = []
        for ch in params:
            if ch in "([":
                depth += 1
            elif ch in ")]":
                depth -= 1
            if ch == "," and depth == 0:
                pieces.append(current)
                current = ""
            else:
                current += ch
        if current.strip():
            pieces.append(current)
        for piece in pieces:
            words = piece.split()
            shape.append("sret" if any(word.startswith("sret") for word in words) else words[0])
        found[symbol(name)] = shape
    return found


GLOBAL = re.compile(r'^@"?([^"\s=]+)"?\s*=\s*(.*?)\b(global|constant)\b')
SHARED = ("linkonce_odr", "weak_odr", "linkonce", "weak", "available_externally")


def linkages(text):
    """Each function and variable the module defines, to how the linker treats it: "internal"
    (this object file's own), "shared" (every object file that needs it brings one and the
    linker keeps one), or "strong" (the one definition in the program), and "+dllexport" when
    the DLL exports it. Two object files that both define a strong one do not link, and one that
    is missing is missed by every other object file."""
    found = {}
    for line in text.split("\n"):
        m = DEFINE.match(line)
        if m:
            name, words = m.group(2), m.group(1).split()
        else:
            g = GLOBAL.match(line)
            if not g or " external " in f" {g.group(2)} " or g.group(2).startswith("extern_weak"):
                continue
            name, words = g.group(1), g.group(2).split()
        if "internal" in words or "private" in words:
            kind = "internal"
        elif any(w in SHARED for w in words):
            kind = "shared"
        else:
            kind = "strong"
        # (clang writes a byte that is not ASCII as "\\C3"; ours may write it as it is.)
        name = re.sub(r"\\([0-9A-Fa-f]{2})", lambda x: bytes([int(x.group(1), 16)]).decode("latin-1"), name.encode("utf-8").decode("latin-1") if any(ord(ch) > 127 for ch in name) else name)
        found[symbol(name)] = kind + ("+dllexport" if "dllexport" in words else "")
    return found


def clang_ir(clang, folder, main):
    command = [clang, "--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-O0", "-S", "-emit-llvm", "-o", "theirs.ll", *language(main)]
    built = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
    if built.returncode != 0:
        sys.exit(f"clang could not write its IR:\n{built.stderr}")
    return open(os.path.join(folder, "theirs.ll"), encoding="utf-8").read()


# What this host and clang cannot match, and why: main() adds to it. Here what clang does wrong on every host.
KNOWN = {
    "virtual_functions_returning_member_pointers_called_through_one": "clang takes the result's address for \"this\" in the function such a pointer holds, which crashes",
}


def counted(case):
    """1 for a failure, or 0 for one this host is known to have (printed all the same)."""
    if case["name"] in KNOWN:
        print(f"  (known here: {KNOWN[case['name']]})")
        return 0
    return 1


def retarget(clang, folder, source, name):
    """`source` (a case, or a module) as a module for the host: `name`."""
    if source.endswith((".cpp", ".c")):
        command = [clang, "--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-O0", "-S", "-emit-llvm", "-o", name + ".win.ll", *language(source)]
        built = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
        if built.returncode != 0:
            return built.stderr
        source = name + ".win.ll"
    text = open(os.path.join(folder, source), encoding="utf-8").read()
    text = re.sub(r'^target datalayout = ".*"$', "", text, flags=re.M)
    text = re.sub(r'^target triple = ".*"$', f'target triple = "{HOST_TRIPLE}"', text, flags=re.M)
    # RTTI's offsets from the image base (unused here: nothing calls the Windows runtime's casts)
    # become absolute addresses, which a program that is not position independent can hold.
    text = text.replace("ptrtoint (ptr @__ImageBase to i64)", "0")
    text = re.sub(r"= comdat (largest|exactmatch|samesize)$", "= comdat any", text, flags=re.M)  # (ELF has only "any")
    # (Type names, %"...", and string constants, c"...", are passed over whole: a string's bytes
    # may hold '@' and '$' before a quote.)
    text = re.sub(r'%"[^"]*"|(?<![\w.$])c"[^"]*"|([@$])"([^"]*)"', lambda m: m.group(0) if m.group(1) is None else m.group(1) + '"' + host_name(m.group(2)) + '"', text)
    with open(os.path.join(folder, name), "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    return ""


def build_and_run(clang, folder, source, exe, optimize):
    level = "-O2" if optimize else "-O0"
    dll = os.path.exists(os.path.join(folder, "dll.cpp"))
    if os.name == "nt":
        command = [clang, "--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", level, *language(source), *([] if source.endswith(".c") else [cpp_standard(source)]), "driver.cpp", "-o", exe] + (["dll.cpp"] if dll else [])
    else:
        error = retarget(clang, folder, source, exe + ".ll") or (retarget(clang, folder, "dll.cpp", "dll.ll") if dll else "")
        if error:
            return None, error
        command = [clang, "-msse4.2", "-w", "-no-pie", level, exe + ".ll", "host_driver.cpp", "host_runtime.cpp", "-o", exe] + (["dll.ll"] if dll else [])
    built = subprocess.run(command, cwd=folder, capture_output=True, encoding="utf-8", errors="replace")
    if built.returncode != 0:
        return None, built.stderr
    try:
        ran = subprocess.run([os.path.join(folder, exe)], cwd=folder, capture_output=True, encoding="utf-8", errors="replace", timeout=60)
    except subprocess.TimeoutExpired:
        return None, f"{exe} did not finish in a minute"
    if ran.returncode != 0:
        return None, f"{exe} exited with {ran.returncode}"
    return ran.stdout.strip(), ""


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--jcc-frontend", "--sema-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang++.exe" if os.name == "nt" else "clang++")
    parser.add_argument("--cases", default=os.path.join(HERE, "..", "..", "tests", "ir", "cases"))
    parser.add_argument("--only", action="append", default=[], help="only the cases whose file name has this in it")
    args = parser.parse_args()
    if os.name != "nt":
        KNOWN.update(HOST_DIFFERENCES)
        version = subprocess.run([args.clang, "--version"], capture_output=True, text=True).stdout
        if not re.search(r"clang version 20\.", version):
            print(f"not the pinned clang 20 ({version.splitlines()[0] if version else args.clang}): a few cases are not compared")
            KNOWN.update(OTHER_CLANG_DIFFERENCES)

    cases = read_cases(args.cases, args.only)
    work = tempfile.mkdtemp(prefix="uc_ir_")
    failures = 0
    functions = 0
    compared = 0
    try:
        for index, case in enumerate(cases):
            folder = os.path.join(work, f"{index:03d}")
            os.makedirs(folder)
            in_c = case["name"].endswith("_in_c")
            main_file = main_file_of(case["name"])
            for name, text in ((main_file, case["text"]), ("driver.cpp", DRIVER_C if in_c else DRIVER), ("predefines.h", predefines_of(case["name"])),
                               ("host_driver.cpp", HOST_DRIVER_C if in_c else HOST_DRIVER), ("host_runtime.cpp", HOST_RUNTIME)):
                with open(os.path.join(folder, name), "w", encoding="utf-8", newline="\n") as f:
                    f.write(text)
            if case["dll"] is not None:
                with open(os.path.join(folder, "dll.cpp"), "w", encoding="utf-8", newline="\n") as f:
                    f.write(case["dll"])
            job, jobs, ours_path = (os.path.join(folder, name) for name in ("job.txt", "jobs.txt", "ours"))
            with open(job, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"cwd {folder}\nmain {main_file}\npredefines {os.path.join(folder, 'predefines.h')}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n")
            with open(jobs, "w", encoding="utf-8", newline="\n") as f:
                f.write(f"{job}\t{ours_path}\n")
            ran = subprocess.run([os.path.abspath(args.jcc_frontend), "--jobs", jobs, "--ir", "--no-debug-info"], capture_output=True)
            if ran.returncode != 0:
                sys.exit(f"case {case['name']}: jcc-frontend failed:\n{ran.stdout.decode(errors='replace')}{ran.stderr.decode(errors='replace')}")
            case["expected"] = open(ours_path + ".ll", encoding="utf-8").read()
            functions += case["expected"].count("\ndefine ")
            left_out = [line for line in case["expected"].split("\n") if line.startswith("; not generated")]
            if left_out and not case["name"].startswith("not_generated"):
                failures += counted(case)
                print(f"case {case['name']}: " + "\n    ".join(left_out))
                continue
            their_ir = clang_ir(args.clang, folder, main_file)
            theirs = signatures(their_ir)
            for name, shape in signatures(case["expected"]).items():
                if name not in theirs:
                    continue  # one clang did not need to write: nothing calls it
                compared += 1
                if theirs[name] != shape:
                    failures += counted(case)
                    print(f"case {case['name']}: {name} is {' '.join(shape)}; clang's is {' '.join(theirs[name])}")
            # Linking with other object files: what both define must be linked the same way, and
            # what clang's alone must define (strong, or exported) must be in ours too.
            # (A function of a template's instance for a lambda or a class declared in a function
            # is this object file's own in clang's and kept once in ours: either links, as its
            # name is the program's only one. An inline constant of a namespace, shared in clang's,
            # may be this object file's own copy in ours, so that LLVM can make it a constant:
            # every object file that uses it has its own, so that links too.)
            our_links, their_links = linkages(case["expected"]), linkages(their_ir)
            for name, kind in their_links.items():
                # (A reference or a pointer to an array of const: "...EA" is cl's name for it and ours, "...EB" clang's.)
                mine = our_links.get(name) or our_links.get(re.sub(r"(@@[0-3][A-T]E[A-D]Y.*(?:\$\$C[B-D]|[QRS]E).*E)[B-D]$", r"\1A", name))
                if name.startswith("llvm.") or case["name"].startswith("not_generated") or (mine == "shared" and kind == "internal") or (mine == "internal" and kind == "shared"):
                    continue
                if mine is None and (kind.startswith("strong") or kind.endswith("dllexport")):
                    failures += counted(case)
                    print(f"case {case['name']}: clang's object file defines {name} ({kind}); ours does not")
                elif mine is not None and mine != kind:
                    failures += counted(case)
                    print(f"case {case['name']}: {name} is {mine}; clang's is {kind}")
            wanted, error = build_and_run(args.clang, folder, main_file, "theirs.exe", False)
            if wanted is None:
                failures += counted(case)
                print(f"case {case['name']}: clang could not build or run the case itself:\n{error[-600:]}")
                continue
            for optimize in (False, True):
                got, error = build_and_run(args.clang, folder, "ours.ll", "ours.exe", optimize)
                how = "-O2" if optimize else "-O0"
                if got is None:
                    failures += counted(case)
                    print(f"case {case['name']}: our module, {how}: {error}")
                elif got != wanted:
                    failures += counted(case)
                    print(f"case {case['name']}: our module, {how}, returns {got}; clang's own returns {wanted}")
    finally:
        shutil.rmtree(work, ignore_errors=True)
    print(f"{len(cases)} cases, {functions} functions generated, {compared} signatures the same as clang's, {failures} failures")
    if failures:
        sys.exit("not written: a module does not do what clang's does")
    changed = [case for case in cases if case["expected"] != case["recorded"]]
    for case in changed:
        with open(os.path.join(args.cases, case["name"] + ".ll"), "w", encoding="utf-8", newline="\n") as f:
            f.write(case["expected"])
    print(f"{len(changed)} modules written to {os.path.normpath(args.cases)}" + (": " + ", ".join(c["name"] for c in changed[:10]) if changed else ""))


if __name__ == "__main__":
    sys.exit(main())
