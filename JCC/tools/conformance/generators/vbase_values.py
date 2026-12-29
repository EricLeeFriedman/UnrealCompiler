# vbase_values.py SEED COUNT: classes with virtual bases, data member pointers and static members of class templates, made by
# value-initialization in every way the language has, their bytes' meanings read back.
import random, sys

seed, count = int(sys.argv[1]), int(sys.argv[2])
R = random.Random(seed)


def case(name):
    out = ["%%%% %s" % name, "static unsigned h = 0;", "static void note(long long x) { h = h * 131 + static_cast<unsigned>(x) + 1; }",
           "typedef __SIZE_TYPE__ size_t;",
           "inline void* operator new(size_t, void* p, int) { return p; }",
           "struct Fill { unsigned char b[1024]; Fill() { for (int i = 0; i < 1024; ++i) b[i] = 0x5a; } };",
           "template <int N> struct T { static int count; static const int k = N * 3; static int bump() { return ++count; } };",
           "template <int N> int T<N>::count = N;"]
    n = R.randint(2, 6)
    member_ptrs = []
    for i in range(n):
        bases = []
        if i:
            for b in R.sample(range(i), min(i, R.choice([0, 1, 1, 2]))):
                bases.append(("virtual " if R.random() < .6 else "") + "S%d" % b)
        members, ptrs = [], []
        for k in range(R.randint(0, 3)):
            kind = R.choice(["int", "int", "char", "ptr", "mptr", "double"])
            if kind == "ptr":
                members.append("int* m%d_%d;" % (i, k))
                ptrs.append(("p", "m%d_%d" % (i, k)))
            elif kind == "mptr":
                members.append("int S%d::* m%d_%d;" % (i, i, k))
                ptrs.append(("m", "m%d_%d" % (i, k)))
            else:
                init = " = %d" % R.randint(1, 9) if R.random() < .15 else ""
                members.append("%s m%d_%d%s;" % (kind, i, k, init))
                ptrs.append(("v", "m%d_%d" % (i, k)))
        if R.random() < .3:
            members.append("virtual int f%d() { return %d; }" % (i, i + 1))
        if R.random() < .25:
            ctor = R.choice(["= default;", "{ note(%d); }" % (100 + i)])
            members.append("S%d() %s" % (i, ctor))
            if ctor.startswith("{"):
                # (A user-provided constructor leaves what it does not name unset: each member has an initializer.)
                members = [m[:-1] + "{};" if m.startswith(("int", "char", "double")) and "=" not in m and "(" not in m else m for m in members]
        if R.random() < .2:
            members.append("static int s%d;" % i)
            out_static = "int S%d::s%d = %d;" % (i, i, R.randint(1, 9))
        else:
            out_static = ""
        head = "struct S%d%s" % (i, (" : " + ", ".join(bases)) if bases else "")
        out.append(head + " { " + " ".join(members) + " };")
        if out_static:
            out.append(out_static)
        member_ptrs.append(ptrs)
    top = n - 1
    out.append("template <class B> struct W : B { int tail; };")
    out.append("struct H { S%d a; int after; S%d arr[2]; };" % (top, top))

    def read(expr, i):
        lines = []
        for kind, m in member_ptrs[i]:
            if kind == "v":
                lines.append("note(static_cast<long long>(%s.%s));" % (expr, m))
            else:
                lines.append("note(%s.%s == nullptr);" % (expr, m))
        return lines

    body = ["h = 0;"]
    for j in range(R.randint(3, 7)):
        t = "S%d" % top
        how = R.randint(0, 7)
        v = "v%d" % j
        if how == 0:
            body.append("{ %s %s = %s(); %s }" % (t, v, t, " ".join(read(v, top))))
        elif how == 1:
            body.append("{ %s %s{}; %s }" % (t, v, " ".join(read(v, top))))
        elif how == 2:
            body.append("{ Fill fill; %s* %s = new (fill.b, 0) %s(); %s }" % (t, v, t, " ".join(read("(*%s)" % v, top))))
        elif how == 3:
            body.append("{ Fill fill; %s* %s = new (fill.b, 0) %s{}; %s }" % (t, v, t, " ".join(read("(*%s)" % v, top))))
        elif how == 4:
            body.append("{ H %s{}; note(%s.after); %s }" % (v, v, " ".join(read(v + ".a", top) + read(v + ".arr[1]", top))))
        elif how == 5:
            body.append("{ W<%s> %s = W<%s>(); note(%s.tail); %s }" % (t, v, t, v, " ".join(read(v, top))))
        elif how == 6:
            body.append("{ Fill fill; W<%s>* %s = new (fill.b, 0) W<%s>(); note(%s->tail); %s }" % (t, v, t, v, " ".join(read("(*%s)" % v, top))))
        else:
            body.append("note(T<%d>::bump() + T<%d>::k);" % (j % 3, (j + 1) % 3))
    body.append("return static_cast<int>(h % 100000007);")
    out.append("int run() {\n    " + "\n    ".join(body) + "\n}")
    return "\n".join(out)


for c in range(count):
    print(case("s%d_%d" % (seed, c)))
