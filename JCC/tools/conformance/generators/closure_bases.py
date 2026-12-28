# closure_bases.py SEED COUNT: random classes whose bases are lambdas' closures: with virtual functions, destructors and copies of
# their own, more bases of every kind, made, copied, given by value, thrown and caught. A class "C" counts its copies, moves and ends.
import random, sys

PRE = '''int c_made, c_copied, c_moved, c_gone, order;
struct C {
    int v;
    C(int x = 1) : v(x) { ++c_made; }
    C(const C& o) : v(o.v + 1) { ++c_copied; }
    C(C&& o) : v(o.v + 2) { ++c_moved; o.v = 0; }
    ~C() { ++c_gone; order = order * 3 + v; }
};
struct P { int p = 5; virtual int go(int x) { return x + p; } virtual ~P() { order = order * 5 + 1; } };
struct Q { virtual int og(int x) { return x * 2; } char q = 3; };
struct E {};
struct N { int n = 7; };
template <class T> T&& mv(T& t) { return static_cast<T&&>(t); }
'''

LAMBDAS = ["[](int x) {{ return x + {k}; }}", "[k](int x) {{ return x + k + {k}; }}", "[&k](int x) {{ return x * k + {k}; }}",
           "[c](int x) {{ return x + c.v; }}", "[c, k](int x) {{ return x + c.v * k; }}", "[k, c](auto x) {{ return int(x + c.v - k); }}",
           "[](auto x) {{ return int(x * {k}); }}", "[c, d = C({k})](int x) {{ return x + c.v + d.v; }}", "[u = 2.5, k](int x) {{ return int(x * u) + k; }}",
           "[s = short({k})](int x) {{ return x + s; }}", "[c = mv(c0)](int x) {{ return x - c.v; }}"]


def bases_of(r, own, args):
    """The bases of a class: the closures `own` (template parameters) and others around them; which is polymorphic by "go"."""
    others = r.sample(["P", "Q", "E", "N"], r.choice([0, 0, 1, 1, 2]))
    if r.random() < .15 and others: others[0] = "virtual " + others[0]
    listed = [(r.choice(["", "", "private ", "public "]) + o, o) for o in own] + [(o, None) for o in others]
    r.shuffle(listed)
    return [text for text, _ in listed], others


def prog(seed):
    r = random.Random(seed)
    L, body = [], []
    classes = []
    for i in range(r.randint(1, 3)):
        packs = r.random() < .3
        inner = r.choice(classes) if classes and r.random() < .6 else None
        if inner is not None:
            name, count = inner["name"], inner["count"]
            own, count_all = [f"{name}<{', '.join('ABF'[:count])}>"], count
        else:
            count_all = r.choice([1, 1, 2, 3])
            own = list("ABF"[:count_all])
        params = "ABF"[:count_all]
        bases, others = bases_of(r, own, params)
        poly = "P" in [o.split()[-1] for o in others] or (inner is not None and inner["poly"])
        mems = []
        for m in range(r.choice([0, 1, 1, 2])):
            mems.append(r.choice([f"int m{m} = {r.randint(1, 9)};", f"C m{m}{{{r.randint(1, 9)}}};", f"char m{m} = {m + 1};", f"double m{m} = 1.5;"]))
        name = f"S{i}"
        args = ", ".join(f"{p} {p.lower()}x" for p in params)
        given = ", ".join(f"{p.lower()}x" for p in params)
        moved = ", ".join(f"mv({p.lower()}x)" if r.random() < .4 else f"{p.lower()}x" for p in params)
        if inner is not None:
            inits = f"{own[0]}({moved})"
        else:
            inits = ", ".join(f"{p}({m})" for p, m in zip(params, moved.split(", ")))
        fs = [f"{name}({args}) : {inits} {{ order += {i + 1}; }}"]
        me = f"int(static_cast<const {params[0]}&>(*this)(x))"
        if r.random() < .5:
            fs.append(f"virtual int go(int x){' override' if poly and r.random() < .5 else ''} {{ return {me} + {i}; }}")
            goes = True
        else:
            goes = poly
        made_copy = r.random()
        if made_copy < .2:
            fs.append(f"{name}(const {name}& o) : {', '.join(f'{b}(o)' for b in own)} {{ order += 10; }}")
        elif made_copy < .35:
            fs += [f"{name}(const {name}&) = default;", f"{name}({name}&&) = default;"]
        ends = r.random()
        if ends < .25: fs.append(f"~{name}() {{ order = order * 7 + {i}; }}")
        elif ends < .45: fs.append(f"virtual ~{name}() {{ order = order * 7 + {i}; }}")
        elif ends < .55: fs.append(f"virtual ~{name}() = default;")
        fs.append(f"int all(int x) const {{ return {' + '.join(f'int(static_cast<const {p}&>(*this)(x))' for p in params)}; }}" if inner is None or not inner["hidden"] else "int all(int x) const { return x; }")
        hidden = any(b.startswith("private") for b in bases) or (inner is not None and inner["hidden"])
        if hidden and inner is not None and inner["hidden"]:
            fs = [f.replace(me, "x") for f in fs]
        L.append(f"template <{', '.join('class ' + p for p in params)}> struct {name} : {', '.join(bases)} {{ {' '.join(mems)} {' '.join(fs)} }};")
        classes.append({"name": name, "count": count_all, "poly": goes, "hidden": hidden, "others": others, "inner": inner,
                        "open": [p for p in params if inner is None and p in bases + [b.replace('public ', '') for b in bases]], "params": params,
                        "virtual_end": goes and ("P" in others), "args": args})
    # What a function does with an object of the class.
    c = classes[-1] if r.random() < .7 else r.choice(classes)
    params, name = c["params"], c["name"]
    T = f"{name}<{', '.join(params)}>"
    take = f"template <class T> int by_value(T t, int x) {{ return t.all(x) * 3 + int(sizeof(T)); }}"
    L += [take, "template <class T> T by_result(const T& t) { return t; }", "template <class T> T by_name(T t) { return t; }"]
    dirs = []
    for _ in range(r.randint(3, 7)):
        k = r.randint(1, 9)
        x = r.choice(["s", "s", "s2"])
        ways = [f"{{ {T} t({x}); h = h * 31 + t.all({k}); }}", f"{{ {T} t(mv({x})); h = h * 31 + t.all({k}); }}", f"h = h * 31 + by_value({x}, {k});",
                f"h = h * 31 + by_result({x}).all({k});", f"h = h * 31 + by_name(by_result({x})).all({k});",
                f"{{ auto* n = new {T}({x}); h = h * 31 + n->all({k}); delete n; }}", f"{{ {T} two[2] = {{{x}, by_result({x})}}; h = h * 31 + two[1].all({k}); }}",
                f"h = h * 31 + __is_trivially_copyable({T}) + __is_empty({T}) * 2 + __is_polymorphic({T}) * 4 + __is_trivially_destructible({T}) * 8 + "
                f"__is_assignable({T}&, const {T}&) * 16 + __is_constructible({T}, const {T}&) * 32 + __is_aggregate({T}) * 64;",
                f"try {{ throw {x}; }} catch ({T}& g) {{ h = h * 31 + g.all({k}); }}", f"try {{ throw by_result({x}); }} catch ({T} g) {{ h = h * 31 + g.all({k}); }}",
                f"try {{ throw &{x}; }} catch ({T}* g) {{ h = h * 31 + g->all({k}); }}",
                f"try {{ {T} t({x}); h += t.all(1); throw {k}; }} catch (int g) {{ h = h * 31 + g; }}"]
        for p in c["open"]:
            if not c["hidden"]:
                ways += [f"try {{ throw {x}; }} catch ({p}& g) {{ h = h * 31 + int(g({k})); }} catch (...) {{ h += 3; }}",
                         f"try {{ throw {x}; }} catch ({p} g) {{ h = h * 31 + int(g({k})); }} catch (...) {{ h += 3; }}",
                         f"try {{ throw &{x}; }} catch ({p}* g) {{ h = h * 31 + int((*g)({k})); }} catch (...) {{ h += 3; }}",
                         f"{{ {p}& b = {x}; {p} b2 = b; h = h * 31 + int(b2({k})); }}"]
        plain = [o.split()[-1] for o in c["others"]]
        if "P" in plain:
            ways += [f"{{ P& b = {x}; h = h * 31 + b.go({k}); h += dynamic_cast<{T}*>(&b) == &{x}; h += dynamic_cast<void*>(&b) == &{x}; h += dynamic_cast<Q*>(&b) != nullptr; }}",
                     f"try {{ throw {x}; }} catch (P& g) {{ h = h * 31 + g.go({k}); }}", f"{{ P* b = new {T}({x}); h = h * 31 + b->go({k}); delete b; }}"] * 2
        if "Q" in plain:
            ways += [f"{{ Q& b = {x}; h = h * 31 + b.og({k}); h += dynamic_cast<{T}*>(&b) == &{x}; }}", f"try {{ throw {x}; }} catch (Q g) {{ h = h * 31 + g.og({k}) + g.q; }}"]
        if "N" in plain:
            ways += [f"{{ N& b = {x}; h = h * 31 + b.n; }}", f"try {{ throw &{x}; }} catch (N* g) {{ h = h * 31 + g->n; }}"]
        dirs.append(r.choice(ways))
    if r.random() < .3:
        p = params[0]
        dirs.append(r.choice([f"try {{ throw ax; }} catch ({p}& g) {{ h = h * 31 + int(g(2)); }}", f"try {{ throw ax; }} catch ({p} g) {{ h = h * 31 + int(g(2)); }}",
                              f"try {{ throw by_result(ax); }} catch (...) {{ h += 9; }}"]))
    L.append(f"template <{', '.join('class ' + p for p in params)}> unsigned use({c['args']}) {{ unsigned h = 1; {{ {T} s({', '.join(p.lower() + 'x' for p in params)}); {T} s2(s); "
             + " ".join(dirs) + " } return h; }")
    for i, p in enumerate(params):
        body.append(f"auto l{i} = {r.choice(LAMBDAS).format(k=r.randint(1, 9))};")
    run = ["int run() {", "    unsigned h = 0;", "    {", "        int k = 3; C c(4); C c0(6);"] + ["        " + b for b in body]
    run += [f"        h = use({', '.join(f'l{i}' for i in range(len(params)))});", "    }",
            "    return int(h * 31 + c_made * 3 + c_copied * 5 + c_moved * 7 + c_gone * 11 + unsigned(order));", "}"]
    return "\n".join(L + run) + "\n"


if __name__ == "__main__":
    seed, n = int(sys.argv[1]), int(sys.argv[2])
    sys.stdout.write(PRE + "".join(f"%% closure_bases-{seed}-{i}\n" + prog(f"{seed}/{i}") for i in range(n)))
