#!/usr/bin/env python3
"""Two files that each have something of their own by the same name, "static int f()", and give it to the same templates.

    two_files_test.py <jcc-frontend> <jcc-backend> <jcc-objrun> <work dir>

What a template makes of such an argument is that file's alone: were it a symbol both files share, the linker would keep one of the two, and
one file would call the other's f. One object file cannot show that, so each pair is linked and run, and must say what each file says
when it is linked alone.
"""
import concurrent.futures
import os
import pathlib
import platform
import subprocess
import sys

TEMPLATES = """\
extern "C" int printf(const char*, ...);
#define OUT_OF_LINE __declspec(noinline)
template <int (*F)()> OUT_OF_LINE int call() { return F(); }
template <int (*F)()> struct Made {
    static int counted;
    static inline int twice = F() * 2;
    OUT_OF_LINE static int all() { return F() + counted + twice; }
    virtual int again() { return F(); }
    template <int N> OUT_OF_LINE static int times() { return F() * N; }
};
template <int (*F)()> int Made<F>::counted = F();
template <int (*F)()> int kept = F();
template <int (*F)()> OUT_OF_LINE int once() { static int first = F(); return first; }
template <class T> OUT_OF_LINE int of_type() { static int first = T::all(); return first; }
template <class T> OUT_OF_LINE int through(T* t) { return t->again(); }
template <int (*F)()> int all_of_function() {
    Made<F>* made = new Made<F>;
    printf(" %d %d %d %d %d %d %d", call<F>(), Made<F>::all(), Made<F>::template times<3>(), kept<F>, once<F>(), of_type<Made<F>>(), through(made));
    return 0;
}
template <const int* P> OUT_OF_LINE int read() { return *P; }
template <const int& R> OUT_OF_LINE int refer() { return R; }
template <const int* P> struct Reader { static const int* place; static int get() { return *place; } };
template <const int* P> const int* Reader<P>::place = P;
struct Object { const int* p; int n; };
template <Object O> OUT_OF_LINE const Object* object() { return &O; }
template <const int* P> int all_of_variable() {
    printf(" %d %d %d %d", read<P>(), refer<*P>(), Reader<P>::get(), *object<Object{P, 1}>()->p);
    return 0;
}
template <class T> OUT_OF_LINE int value() { return T{}.get(); }
template <class T> struct Holder { static int number; virtual int get() { return T{}.get(); } };
template <class T> int Holder<T>::number = T{}.get();
template <class T> OUT_OF_LINE int number_of(T) { static int first = T{}.get(); return first; }
template <class T> int all_of_type() {
    Holder<T>* holder = new Holder<T>;
    printf(" %d %d %d %d", value<T>(), Holder<T>::number, holder->get(), number_of(T{}));
    return 0;
}
"""

# What a file has alone (with N, which is 1 in one file and 2 in the other), and what is made of it.
OWN = {
    "static_function": ("static int f() { return N; }", "all_of_function<f>()"),
    "unnamed_function": ("namespace { int f() { return N; } }", "all_of_function<f>()"),
    "constexpr_function": ("static constexpr int f() { return N; }", "all_of_function<&f>()"),
    "function_template": ("template <int K> static int f() { return N * K; }", "all_of_function<f<3>>()"),
    "member_function": ("namespace { struct S { static int f() { return N; } }; }", "all_of_function<S::f>()"),
    "lambda": ("static constexpr int (*f)() = [] { return N; };", "all_of_function<f>()"),
    "static_variable": ("static int v = N;", "all_of_variable<&v>()"),
    "unnamed_variable": ("namespace { int v = N; }", "all_of_variable<&v>()"),
    "constant": ("constexpr int v = N;", "all_of_variable<&v>()"),
    "element": ("static int v[3] = {0, N, 5};", "all_of_variable<&v[1]>()"),
    "member": ("static struct { int a; int b; } v = {7, N};", "all_of_variable<&v.b>()"),
    "constant_object_in_a_table": (
        "struct Row { int a[3]; };\nconstexpr Row other = {{7, N, 5}}, v = {{7, N, 5}};\nconstexpr const int* t[] = {other.a, v.a + 1};",
        "all_of_variable<&*(t[1] + 0)>()",
    ),
    "unnamed_type": ("namespace { struct T { int get() const { return N; } }; }", "all_of_type<T>()"),
    "type_in_unnamed_type": ("namespace { struct S { struct T { int get() const { return N; } }; }; }", "all_of_type<S::T>()"),
    "template_of_unnamed_type": ("namespace { struct S { static int n() { return N; } }; }\ntemplate <class U> struct T { int get() const { return U::n(); } };", "all_of_type<T<S>>()"),
    "template_of_function": ("static int f() { return N; }\ntemplate <int (*F)()> struct T { int get() const { return F(); } };", "all_of_type<T<f>>()"),
}

# The other way round: what both files have from a header is the program's one, so the second file to ask finds what the first left there.
SHARED = """\
extern "C" int printf(const char*, ...);
inline auto plain() { return [](int v) { static int s; return ++s * 10 + v; }; }
inline auto generic() { return [](auto v) { static int s; return ++s * 10 + (int)v; }; }
inline auto in_mutable() { return [](int v) mutable { static int s; return ++s * 10 + v; }; }
template <class T> auto in_template() { return [](auto v) { static int s; return ++s * 10 + (int)v; }; }
#define ASK() plain()(1), generic()(1) + generic()((char)2) * 1000, in_mutable()(3), in_template<long>()(4)
"""
SHARED_PRINTS = "first 11 12011 13 14\nsecond 21 22021 23 24\n"


# Two files of one name in two folders, "a/util.cpp" and "b/util.cpp", as two libraries have them: what each class is given (its copy, move,
# assignment and destructor) is that file's, though the classes have the same name. So are the functions written in such a class, in one local
# to a function of the file, and in an instance of a template for one.
GIVEN = """\
extern "C" int printf(const char*, ...);
struct Part {
    int v;
    Part(int v) : v(v) {}
    Part(const Part& o) : v(o.v * N) {}
    Part& operator=(const Part& o) { v = o.v + N; return *this; }
    ~Part() { printf(" %d", v); }
};
"""
GIVEN_USE = """\
template <class T> struct Holder { T made; Part a, b, c, d; };
namespace { struct Own { Part a, b, c, d; int e[N]; }; struct Tag { char c; }; }
static auto number = [] { return N; };
#define OUT_OF_LINE __declspec(noinline)
struct Asked { virtual int asked() = 0; };
template <class T> struct Written {
    OUT_OF_LINE Written() {}
    OUT_OF_LINE int get() { static int first = T().get(); return first; }
    OUT_OF_LINE static int all() { return T().get(); }
    template <class U> OUT_OF_LINE int with(U) { return T().get(); }
};
template <class T> OUT_OF_LINE int of(T t) { return t.get(); }
template <class T> OUT_OF_LINE int in_template(T t) { struct Local { OUT_OF_LINE int get() { return N; } }; return Local().get(); }
namespace { struct Get { OUT_OF_LINE int get() { return N; } struct In { OUT_OF_LINE int get() { return N * 2; } }; }; enum class Kind { a }; }
struct { int a; } state = {N * 6};
enum { kNone, kFirst } kind = kFirst;
OUT_OF_LINE int taken(Get g) { return g.get(); }
OUT_OF_LINE int named(decltype(state)* s) { return s->a; }
Kind made() { return Kind::a; }
template <class T> struct Named { OUT_OF_LINE int get() { return N; } };
static int local() {
    struct Q : Asked {
        int v;
        OUT_OF_LINE Q() : v(N) {}
        OUT_OF_LINE ~Q() { printf(" ~%d", N); }
        OUT_OF_LINE int get() { return v; }
        int asked() override { return N * 5; }
        struct In { OUT_OF_LINE int get() { return N * 3; } };
    } q;
    auto in_lambda = [] { struct R { OUT_OF_LINE int get() { return N * 4; } }; return R().get(); };
    Asked* asked = &q;
    printf(" %d %d %d %d %d %d", q.get(), Q::In().get(), in_lambda(), asked->asked(), Written<Q::In>().get(), of(Q::In()));
    return 0;
}
static int written() {
    printf(" %d %d %d %d %d", Get().get(), Get::In().get(), Written<Get>().get(), Written<Get>::all(), Written<Get>().with(1));
    printf(" %d %d %d", of(Get()), in_template(Get()), Named<Kind>().get());
    printf(" %d %d %d %d", taken(Get()), named(&state), kind, made() == Kind::a);
    return local();
}
int FUNCTION() {
    written();
    Own x = {1, 2, 3, 4, {5}};
    Own y = x;
    y = x;
    Holder<decltype(number)> h = {number, 5, 6, 7, 8};
    Holder<decltype(number)> i = h;
    Holder<Tag> j = {{0}, 9, 10, 11, 12};
    Holder<Tag> k = j;
    k = j;
    return i.made() - N;
}
"""


def compile_file(tools, work, name, source):
    (work / f"{name}.cpp").write_text(source, encoding="utf-8", newline="\n")
    (work / f"{name}.job").write_text(f"cwd {work}\nmain {name}.cpp\npredefines {work / 'predefines.h'}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n", encoding="utf-8", newline="\n")
    (work / f"{name}.list").write_text(f"{work / f'{name}.job'}\t{work / name}\n", encoding="utf-8", newline="\n")
    subprocess.run([tools[0], "--jobs", str(work / f"{name}.list"), "--ir"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60)
    text = (work / f"{name}.ll").read_text(encoding="utf-8")
    refused = [line for line in text.splitlines() if line.startswith("; not generated")]
    if refused:
        raise RuntimeError(f"{name}: {refused[0]}")
    made = subprocess.run([tools[1], "compile", str(work / f"{name}.ll"), "-o", str(work / f"{name}.obj")], capture_output=True, text=True, timeout=60)
    if made.returncode:
        raise RuntimeError(f"{name}: jcc-backend: {made.stderr[-500:]}")
    return str(work / f"{name}.obj")


def run(tools, objects):
    ran = subprocess.run([tools[2], *objects], capture_output=True, text=True, timeout=60)
    if ran.returncode:
        raise RuntimeError(f"{' '.join(map(os.path.basename, objects))}: exit code {ran.returncode} {ran.stderr[-300:]}")
    return ran.stdout


def check(job):
    tools, work, name = job
    has, use = OWN[name]
    try:
        files, alone = [], []
        for n, function in ((1, "one"), (2, "two")):
            files.append(compile_file(tools, work, f"{name}_{function}", f"{TEMPLATES}constexpr int N = {n};\n{has}\nint {function}() {{ return {use}; }}\n"))
            main = compile_file(tools, work, f"{name}_main_{function}", f'int {function}();\nint main() {{ return {function}(); }}\n')
            alone.append(run(tools, [main, files[-1]]))
        main = compile_file(tools, work, f"{name}_main", "int one();\nint two();\nint main() { return one() + two(); }\n")
        for order in (files, files[::-1]):
            together = run(tools, [main, *order])
            if together != alone[0] + alone[1]:
                return f"{name}: linked together they print{together}, alone{alone[0]} and{alone[1]}"
        if alone[0] == alone[1] or not alone[0]:
            return f"{name}: the two files print the same,{alone[0]}"
    except (RuntimeError, OSError, subprocess.SubprocessError) as error:
        return str(error)
    return None


def check_given(tools, work):
    try:
        files, alone = [], []
        for n, function in ((1, "one"), (2, "two")):
            folder = work / f"given_{function}"
            folder.mkdir(exist_ok=True)
            (folder / "predefines.h").write_text((work / "predefines.h").read_text(encoding="utf-8"), encoding="utf-8", newline="\n")
            source = (GIVEN.replace("Part", f"Part{n}") + GIVEN_USE.replace("Part", f"Part{n}")).replace("FUNCTION", function)
            files.append(compile_file(tools, folder, "util", f"constexpr int N = {n};\n{source}"))
            main = compile_file(tools, work, f"given_main_{function}", f"int {function}();\nint main() {{ return {function}(); }}\n")
            alone.append(run(tools, [main, files[-1]]))
        main = compile_file(tools, work, "given_main", "int one();\nint two();\nint main() { return one() + two(); }\n")
        for order in (files, files[::-1]):
            together = run(tools, [main, *order])
            if together != alone[0] + alone[1]:
                return f"given: linked together they print{together}, alone{alone[0]} and{alone[1]}"
    except (RuntimeError, OSError, subprocess.SubprocessError) as error:
        return str(error)
    return None if alone[0] != alone[1] and alone[0] else f"given: the two files print the same,{alone[0]}"


def check_shared(tools, work):
    try:
        second = compile_file(tools, work, "shared_second", SHARED + 'void second() { printf("second %d %d %d %d\\n", ASK()); }\n')
        first = compile_file(tools, work, "shared_first", SHARED + 'void second();\nint main() { printf("first %d %d %d %d\\n", ASK()); second(); return 0; }\n')
        together = run(tools, [first, second])
    except (RuntimeError, OSError, subprocess.SubprocessError) as error:
        return str(error)
    return None if together == SHARED_PRINTS else f"shared: the two files print {together!r}, one program prints {SHARED_PRINTS!r}"


def main():
    tools = [os.path.abspath(tool) for tool in sys.argv[1:4]]
    work = pathlib.Path(sys.argv[4]).resolve()
    if platform.system() != "Linux" or platform.machine().lower() not in ("x86_64", "amd64"):
        print("SKIPPED: jcc-objrun runs on Linux x86-64 only")
        return 0
    work.mkdir(parents=True, exist_ok=True)
    (work / "predefines.h").write_text("#define _MSC_VER 1944\n#define _WIN64 1\n#define __cplusplus 202002L\n#define _MSVC_LANG 202002L\n", encoding="utf-8", newline="\n")
    with concurrent.futures.ThreadPoolExecutor(min(os.cpu_count() or 1, 16)) as pool:
        wrong = [answer for answer in pool.map(check, [(tools, work, name) for name in OWN]) if answer]
    wrong += [answer for answer in [check_shared(tools, work), check_given(tools, work)] if answer]
    print("\n".join(wrong + [f"{len(OWN)} pairs of files linked and run, {len(wrong)} wrong"]))
    return 1 if wrong else 0


if __name__ == "__main__":
    sys.exit(main())
