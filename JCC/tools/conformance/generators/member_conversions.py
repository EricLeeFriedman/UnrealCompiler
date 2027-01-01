# member_conversions.py SEED COUNT: pointers to data members and to functions of classes of every inheritance model, converted
# up and down, kept null, made in constants, tables and template arguments, then used on objects that hold the member.
import random, sys

seed, count = int(sys.argv[1]), int(sys.argv[2])
R = random.Random(seed)


def case(name):
    n = R.randint(3, 7)
    bases = []  # [(index, virtual)] of each class
    for i in range(n):
        own = []
        if i and R.random() < .85:
            for b in sorted(R.sample(range(i), min(i, R.choice([1, 1, 1, 2, 2, 3])))):
                own.append((b, R.random() < .22))
        bases.append(own)

    def virtual_bases(d, seen):
        for x, virtual in bases[d]:
            if virtual:
                seen.add(x)
            virtual_bases(x, seen)
        return seen

    # Which subobjects of class b an object of class d has: those reached the same way after the last virtual base are one.
    def subobjects(d, b, way=()):
        if d == b:
            return {way}
        found = set()
        for x, virtual in bases[d]:
            found |= subobjects(x, b, (("virtual", x),) if virtual else way + (x,))
        return found

    def unambiguous(d, b):
        return len(subobjects(d, b)) == 1

    def through_virtual(d, b):
        return any(way and isinstance(way[0], tuple) for way in subobjects(d, b))

    def converts(b, d):  # T b::* to T d::*: b is an unambiguous base of d, through no virtual base
        return b != d and subobjects(d, b) and len(subobjects(d, b)) == 1 and not through_virtual(d, b)

    polymorphic = [False] * n
    virtual_fn = []
    for i in range(n):
        inherited = any(polymorphic[b] for b, _ in bases[i])
        own = R.random() < .35
        polymorphic[i] = inherited or own
        virtual_fn.append(own)

    model_depth = [0] * n
    for i in range(n):
        d = max([model_depth[b] for b, _ in bases[i]], default=0)
        if virtual_bases(i, set()):
            d = 2
        elif len(bases[i]) > 1 or (polymorphic[i] and bases[i] and not polymorphic[bases[i][0][0]]):
            d = max(d, 1)
        model_depth[i] = d

    out = ["%%%% %s" % name, 'extern "C" int printf(const char*, ...);']
    pragma = R.random()
    if pragma < .12:
        fits = ["single_inheritance", "multiple_inheritance", "virtual_inheritance"][max(model_depth):]
        out.append("#pragma pointers_to_members(full_generality, %s)" % R.choice(fits))
    for i in range(n):
        r = R.random()
        depth = model_depth[i]
        if r < .2:
            model = ["__single_inheritance", "__multiple_inheritance", "__virtual_inheritance"][depth]
            out.append("class %s S%d;" % (model, i))
        else:
            out.append("struct S%d;" % i)
    # (A pointer named before its class is defined has the representation for any class.)
    early = [i for i in range(n) if R.random() < .18]
    for i in early:
        out += ["typedef int S%d::*D%d;" % (i, i), "typedef int (S%d::*F%d)(int);" % (i, i), "static D%d early_d%d; static F%d early_f%d;" % (i, i, i, i)]
    for i in range(n):
        head = "struct S%d" % i
        if bases[i]:
            head += " : " + ", ".join(("virtual public " if v else "public ") + "S%d" % b for b, v in bases[i])
        body = ["int a%d = %d;" % (i, 10 * i + 1), "int b%d = %d;" % (i, 10 * i + 2)]
        if R.random() < .3:
            body.insert(0, "char pad%d[%d] = {};" % (i, R.randint(1, 9)))
        body.append("int f%d(int k) { return a%d * 100 + k; }" % (i, i))
        body.append("int g%d(int k) { return b%d * 100 + k + %d; }" % (i, i, i))
        if virtual_fn[i]:
            body.append("virtual int v%d(int k) { return a%d * 1000 + k; }" % (i, i))
        # Override what a base declares virtual, now and then.
        for b in range(i):
            if virtual_fn[b] and unambiguous(i, b) and converts(b, i) and R.random() < .35:
                body.append("int v%d(int k) override { return a%d * 2000 + k + %d; }" % (b, i, i))
        out.append(head + " { " + " ".join(body) + " };")
    for i in early:
        out.append("static int read_early%d() { return (early_d%d ? 1 : 0) + (early_f%d ? 2 : 0); }" % (i, i, i))

    decls, code, tables = [], [], []
    uid = [0]

    def new(prefix):
        uid[0] += 1
        return "%s%d" % (prefix, uid[0])

    code.append("unsigned h = 0;")
    code.append('auto note = [&](int x) { printf("%d ", x); h = h * 131 + static_cast<unsigned>(x); };')
    for i in range(n):
        code.append("S%d o%d; o%d.a%d += %d;" % (i, i, i, i, i))
    for i in early:
        code.append("note(read_early%d());" % i)
    use_templates = []
    for trial in range(R.randint(6, 14)):
        x = R.randrange(n)
        func = R.random() < .55
        if func:
            names = ["f%d" % x, "g%d" % x] + (["v%d" % x] if virtual_fn[x] else [])
        else:
            names = ["a%d" % x, "b%d" % x]
        member = R.choice(names)
        null = R.random() < .12

        # A walk from x through classes, up and down, in which the member stays one the target can name.
        steps = [x]
        at = x
        ups = []
        for _ in range(R.randint(1, 4)):
            choices = [("up", d) for d in range(n) if converts(at, d)] + [("down", b) for b in range(n) if converts(b, at)]
            # (Each class on the way holds the member, or is a base of the one that does.)
            choices = [(w, c) for w, c in choices if c == x or converts(x, c) or converts(c, x)]
            # (A function pointer of a class with single inheritance has nowhere to keep how far "this" moves.)
            if func:
                choices = [(w, c) for w, c in choices if not (converts(c, x) and model_depth[c] == 0 and model_depth[x] > 0)]
            if not choices:
                break
            way, to = R.choice(choices)
            steps.append(to)
            at = to
        value = "nullptr" if null else "&S%d::%s" % (x, member)
        if len(steps) == 1 and R.random() < .5:
            continue
        # The objects it may be applied to: one whose class holds both the member and the class the pointer is of.
        users = []
        for z in range(n):
            if unambiguous(z, at) and unambiguous(z, x):
                users.append(z)
        expression = value
        previous = x
        for to in steps[1:]:
            if converts(previous, to) and R.random() < .5:
                expression = "implicit<%s>(%s)" % (alias(func, to), expression)
            else:
                expression = "static_cast<%s>(%s)" % (alias(func, to), expression)
            previous = to
        if len(steps) == 1:
            expression = "static_cast<%s>(%s)" % (alias(func, x), value)
        else:
            # The first operand must have the type of x's member, not of a base of it.
            expression = expression.replace(value, "static_cast<%s>(%s)" % (alias(func, x), value), 1)
        kind = R.choice(["local", "local", "constexpr", "global", "table", "template", "param", "lambda", "step"])
        if kind == "template" and len(steps) > 1:
            kind = "table"
        # (clang 20.1.8 calls through some converted constants of function pointers with the wrong "this".)
        if kind == "constexpr" and len(steps) > 1 and not null:
            kind = "global"
        var = new("p")
        ptr = alias(func, at)
        if kind == "local":
            code.append("%s %s = %s;" % (ptr, var, expression))
        elif kind == "constexpr":
            code.append("static constexpr %s %s = %s;" % (ptr, var, expression))
        elif kind == "global":
            decls.append("static %s %s = %s;" % (ptr, var, expression))
        elif kind == "table":
            other = new("t")
            decls.append("static %s %s[3] = { %s, nullptr, %s };" % (ptr, other, expression, expression))
            code.append("%s %s = %s[%d];" % (ptr, var, other, R.choice([0, 2])))
            code.append("note(%s[1] == nullptr);" % other)
        elif kind == "template":
            holder = new("T")
            decls.append("template <%s P> struct %s { static %s get() { return P; } };" % (ptr, holder, ptr))
            code.append("%s %s = %s<%s>::get();" % (ptr, var, holder, expression))
        elif kind == "param":
            f = new("pass")
            decls.append("static %s %s(%s p) { return p; }" % (ptr, f, ptr))
            code.append("%s %s = %s(%s);" % (ptr, var, f, expression))
        elif kind == "lambda":
            code.append("auto make%s = [m = %s]() { return m; }; %s %s = make%s();" % (var, expression, ptr, var, var))
        else:
            # Converted one step at a time from variables, as the program runs.
            prior = x
            cur = new("q")
            code.append("%s %s = %s;" % (alias(func, x), cur, value))
            for to in steps[1:]:
                nxt = new("q")
                code.append("%s %s = static_cast<%s>(%s);" % (alias(func, to), nxt, alias(func, to), cur))
                cur = nxt
            code.append("%s %s = %s;" % (ptr, var, cur))
        code.append("note(%s == nullptr); note(%s ? 7 : 8);" % (var, var))
        if not func:
            code.append("note(%s == static_cast<%s>(nullptr));" % (var, ptr))
        if not null and users:
            for z in R.sample(users, min(len(users), 2)):
                how = R.choice([".", "->"])
                obj = "o%d" % z
                if how == "->":
                    bp = new("bp")
                    code.append("S%d* %s = &o%d;" % (at, bp, z))
                    left = "%s->*%s" % (bp, var)
                else:
                    left = "o%d.*%s" % (z, var)
                if func:
                    code.append("note((%s)(%d));" % (left, trial))
                else:
                    code.append("note(%s); %s += %d; note(%s);" % (left, left, trial + 1, left))
            if not func and R.random() < .5:
                back = new("r")
                if converts(at, x) or converts(x, at):
                    code.append("%s %s = static_cast<%s>(%s); note(%s == &S%d::%s);" % (alias(func, x), back, alias(func, x), var, back, x, member))
    out.append("template <class T> T implicit(T v) { return v; }")
    aliases = []
    for i in range(n):
        aliases += ["typedef int S%d::*MD%d;" % (i, i), "typedef int (S%d::*MF%d)(int);" % (i, i)]
    out += aliases + decls
    out.append("int run() {")
    out += ["    " + c for c in code]
    out.append("    return static_cast<int>(h);")
    out.append("}")
    return "\n".join(out)


def alias(func, c):
    return ("MF%d" if func else "MD%d") % c


for i in range(count):
    print(case("m%d" % i))
