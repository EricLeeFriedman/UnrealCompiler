#!/usr/bin/env python3
r"""Writes src/pp/pp_features.inc: clang's answers to __has_feature(x) and its relatives.

The preprocessor answers these questions from tables instead of knowing every feature,
attribute, builtin and warning clang has. This script collects the names that are asked
anywhere in the given source trees (and any names in the existing table, and any
"unknown-query" lines a jcc-preprocess run printed), asks clang about each with the flags of a
captured Unreal compile, and writes the table.

    python tools/pp/gen_feature_tables.py --quick-cache bench-results/quick-cache/jcc ^
        --tree engine/Engine/Source --tree "C:/Program Files (x86)/Windows Kits/10/Include" ...

Run it again when the clang version or the flags change, or when the comparison reports an
unknown query. The answers depend on both: __has_feature(cxx_rtti) is 0 only because Unreal
compiles with /GR-.
"""
import argparse
import json
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import clang_args  # noqa: E402

TABLES = [
    ("__has_feature", "kHasFeature"), ("__has_extension", "kHasExtension"), ("__has_builtin", "kHasBuiltin"),
    ("__has_constexpr_builtin", "kHasConstexprBuiltin"), ("__has_attribute", "kHasAttribute"),
    ("__has_cpp_attribute", "kHasCppAttribute"), ("__has_c_attribute", "kHasCAttribute"),
    ("__has_declspec_attribute", "kHasDeclspecAttribute"), ("__has_warning", "kHasWarning"),
    ("__is_identifier", "kIsIdentifier"), ("__is_target_arch", "kIsTargetArch"),
    ("__is_target_vendor", "kIsTargetVendor"), ("__is_target_os", "kIsTargetOs"),
    ("__is_target_environment", "kIsTargetEnvironment"),
]
BUILTINS = {name for name, _ in TABLES}
ASKED = re.compile(rb"\b(__has_\w+|__is_identifier|__is_target_\w+)\s*\(\s*(\"[^\"\n]*\"|[A-Za-z_][\w:]*)\s*\)")
# The features clang has for C++ and C (Features.def), asked about whether or not a source of the engine does: a library may.
FEATURES = """
address_sanitizer assume_nonnull attribute_analyzer_noreturn attribute_availability attribute_cf_returns_on_parameters
attribute_deprecated_with_message attribute_ext_vector_type attribute_overloadable attribute_unavailable_with_message
blocks c_alignas c_alignof c_atomic c_fixed_enum c_generic_selections c_static_assert c_thread_local
coverage_sanitizer cxx_abi_relative_vtable cxx_access_control_sfinae cxx_aggregate_nsdmi cxx_alias_templates
cxx_alignas cxx_alignof cxx_attributes cxx_attributes_on_using_declarations cxx_auto_type cxx_binary_literals
cxx_constexpr cxx_contextual_conversions cxx_decltype cxx_decltype_auto cxx_decltype_incomplete_return_types
cxx_default_function_template_args cxx_defaulted_functions cxx_delegating_constructors cxx_deleted_functions
cxx_exceptions cxx_explicit_conversions cxx_fixed_enum cxx_generalized_initializers cxx_generic_lambdas
cxx_implicit_moves cxx_inheriting_constructors cxx_init_captures cxx_inline_namespaces cxx_lambdas
cxx_local_type_template_args cxx_noexcept cxx_nonstatic_member_init cxx_nullptr cxx_override_control cxx_range_for
cxx_raw_string_literals cxx_reference_qualified_functions cxx_relaxed_constexpr cxx_return_type_deduction cxx_rtti
cxx_rvalue_references cxx_static_assert cxx_strong_enums cxx_thread_local cxx_trailing_return cxx_unicode_literals
cxx_unrestricted_unions cxx_user_literals cxx_variable_templates cxx_variadic_templates dataflow_sanitizer datasizeof
enumerator_attributes gnu_asm gnu_asm_goto_with_outputs gnu_asm_goto_with_outputs_full has_nothrow_assign
has_nothrow_constructor has_nothrow_copy has_trivial_assign has_trivial_constructor has_trivial_copy
has_trivial_destructor has_virtual_destructor hwaddress_sanitizer is_abstract is_base_of is_class is_convertible_to
is_empty is_enum is_final is_literal is_pod is_polymorphic is_standard_layout is_trivial is_trivially_assignable
is_trivially_constructible is_trivially_copyable is_union kcfi leak_sanitizer macho matrix_types memory_sanitizer
memory_tagging modules nullability nullability_on_arrays objc_arc overloadable_unmarked
pragma_clang_attribute_namespaces ptrauth_intrinsics statement_attributes_with_gnu_syntax swiftcc thread_sanitizer tls
undefined_behavior_sanitizer underlying_type
""".split()
# Answers for what we implement or may safely pass over, where the clang asked says 0 or is not asked (a compile of the engine asks
# none of these): clang 20.1.8's answers for the same target.
IMPLEMENTED = {
    "__has_cpp_attribute": {n: 1 for n in "_Clang::__no_specializations__ clang::no_specializations".split()},
    "__has_attribute": {n: 1 for n in "__const counted_by dllexport error warning tls_model nonblocking no_sanitize_address no_sanitize_memory "
                        "no_sanitize_thread lockable scoped_lockable exclusive_lock_function exclusive_trylock_function shared_lock_function "
                        "shared_trylock_function unlock_function".split()},
    "__has_builtin": {n: 1 for n in "__builtin_FILE_NAME __builtin_FUNCSIG __builtin_verbose_trap __builtin_ia32_emms "
                      "__reference_converts_from_temporary".split()},
    "__has_feature": {n: 1 for n in "attribute_availability_app_extension attribute_availability_in_templates attribute_availability_swift "
                      "attribute_availability_with_message attribute_availability_with_replacement attribute_availability_with_strict "
                      "attribute_availability_with_version_underscores attribute_deprecated_with_replacement attribute_unused_on_fields "
                      "cxx_constexpr_string_builtins is_constructible nullability_on_classes".split()},
    "__has_c_attribute": {"_Noreturn": 202202, "fallthrough": 201910, "gnu::transparent_union": 1, "maybe_unused": 202106, "nodiscard": 202003,
                          "noreturn": 202202, "deprecated": 201904},
}
VALID_NAME = re.compile(r"^(\"-W[\w+=#.-]*\"|[A-Za-z_]\w*(::[A-Za-z_]\w*)?)$")
SOURCE_EXTENSIONS = (".h", ".hpp", ".hxx", ".inl", ".inc", ".c", ".cc", ".cpp", ".cxx", ".def", "")


def warning_names(clang):
    """Every word in clang's program that may be the name of a warning. Clang says which are: a pragma that is asked for this way
    ("#if __has_warning(...)") and left out makes a warning, or an error, of ours that clang does not give."""
    data = open(clang, "rb").read()
    return {name.decode() for name in re.findall(rb"(?<![ -~])[#\w][\w+=#.-]{1,60}(?![ -~])", data, re.ASCII)}


def scan_tree(tree, asked):
    for folder, _, names in os.walk(tree):
        for name in names:
            if not name.lower().endswith(SOURCE_EXTENSIONS[:-1]) and "." in name:
                continue
            try:
                data = open(os.path.join(folder, name), "rb").read()
            except OSError:
                continue
            if b"__has_" not in data and b"__is_" not in data:
                continue
            for builtin, what in ASKED.findall(data):
                asked.add((builtin.decode(), what.decode(errors="replace")))


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--quick-cache", required=True, help="a quick-benchmark cache folder, for the compile flags")
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--tree", action="append", default=[], help="scan this folder for names (repeatable)")
    parser.add_argument("--unknown", action="append", default=[], help="a file with jcc-preprocess's unknown-query lines")
    parser.add_argument("--out", default=os.path.join(os.path.dirname(__file__), "..", "..", "src", "pp", "pp_features.inc"))
    args = parser.parse_args()

    asked = set()
    if os.path.exists(args.out):
        table = None
        for line in open(args.out, encoding="utf-8"):
            m = re.match(r"const Feature (\w+)\[\]", line)
            if m:
                table = next(b for b, t in TABLES if t == m.group(1))
            m = re.match(r'\s*\{"((?:[^"\\]|\\.)*)", (-?\d+)\},', line)
            if m and table and m.group(1):
                asked.add((table, m.group(1).replace('\\"', '"')))
    for path in args.unknown:
        for line in open(path, encoding="utf-8", errors="replace"):
            parts = line.rstrip("\r\n").split(" ", 2)
            if len(parts) == 3 and parts[0] == "unknown-query":
                asked.add((parts[1], parts[2]))
    for tree in args.tree:
        scan_tree(tree, asked)
    # __has_warning takes a string, the attribute questions may take scope::name, the rest one name.
    def well_formed(builtin, name):
        if not VALID_NAME.match(name):
            return False
        if builtin == "__has_warning":
            return name.startswith('"')
        if name.startswith('"'):
            return False
        return "::" not in name or builtin in ("__has_cpp_attribute", "__has_c_attribute")
    maybe = {("__has_warning", f'"-W{name}"') for name in warning_names(args.clang)} - asked
    asked |= maybe
    # (And each type trait the frontend implements, whether or not a source asks for it: a header may.)
    traits_source = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "src", "sema", "sema_traits.cpp")
    with open(traits_source, encoding="utf-8") as f:
        for name in re.findall(r'\{"(__[a-z_0-9]+)", Trait::', f.read()):
            asked.add(("__has_builtin", name))
    asked.update((builtin, name) for builtin in ("__has_feature", "__has_extension") for name in FEATURES)
    asked.update((builtin, name) for builtin, answers in IMPLEMENTED.items() for name in answers)
    asked = sorted((b, n) for b, n in asked if b in BUILTINS and well_formed(b, n))

    capture = json.load(open(os.path.join(args.quick_cache, "capture.json"), encoding="utf-8"))
    action = capture["sample"][0]
    flat = clang_args.flatten(action["args"], action["cwd"])
    flags = [a for a in flat[1:] if not a.startswith(("/FI", "-FI"))]
    probe = os.path.abspath(os.path.join(os.path.dirname(args.out), "..", "..", "build", "feature_probe.cpp"))
    os.makedirs(os.path.dirname(probe), exist_ok=True)
    with open(probe, "w", encoding="utf-8", newline="\n") as f:
        for index, (builtin, name) in enumerate(asked):
            f.write(f"UCQ {index} {builtin}({name})\n")
    result = subprocess.run([args.clang, probe, *flags, "-E", "-EP", "-Wno-error"], cwd=action["cwd"], capture_output=True)
    if result.returncode != 0:
        sys.exit(f"clang failed:\n{result.stderr.decode(errors='replace')[:4000]}")
    values = {}
    for line in result.stdout.decode(errors="replace").splitlines():
        m = re.match(r"\s*UCQ (\d+) (-?\d+)[A-Za-z]*\s*$", line)
        if m:
            values[asked[int(m.group(1))]] = int(m.group(2))
    # Builtins we implement that the clang asked has not got yet (it is older): the answer a newer one gives.
    for name in ("__builtin_is_implicit_lifetime", "__builtin_is_virtual_base_of"):
        values[("__has_builtin", name)] = 1
    values.update(((builtin, name), value) for builtin, answers in IMPLEMENTED.items() for name, value in answers.items())
    values = {a: value for a, value in values.items() if value != 0 or a not in maybe}
    missing = [a for a in asked if a not in values and a not in maybe]
    if missing:
        print(f"clang gave no number for {len(missing)} names, for example {missing[:5]}; they are left out")

    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        f.write("// Generated by tools/pp/gen_feature_tables.py from clang's own answers. Do not edit.\n")
        f.write("// Each table is sorted by name; the first entry is a placeholder so no table is empty.\n")
        for builtin, table in TABLES:
            f.write(f"const Feature {table}[] = {{\n    {{\"\", 0}},\n")
            names = sorted((n.encode(), v) for (b, n), v in values.items() if b == builtin)
            for name, value in names:
                text = name.decode().replace("\\", "\\\\").replace('"', '\\"')
                f.write(f'    {{"{text}", {value}}},\n')
            f.write("};\n")
    print(f"{len(values)} answers written to {os.path.normpath(args.out)}")


if __name__ == "__main__":
    sys.exit(main())
