#!/usr/bin/env python3
"""vla.py SEED [FUNCTIONS]: a program of variable-length arrays of classes and arrays filled by lists, in loops, blocks,
switches and lambdas, left by break, continue, goto, return and a throw from a constructor. It prints what is made and
destroyed."""
import random, sys

r = random.Random(int(sys.argv[1]))
count = int(sys.argv[2]) if len(sys.argv) > 2 else 12
ids = [0]
def num():
    ids[0] += 1
    return ids[0]

def arg():
    return r.choice(["Tmp(%d)" % num(), "Tmp(%d).v" % num(), "%d" % num()])

def lst(n):
    return ", ".join(r.choice(["Tmp(%d)", "Tmp(%d).v", "%d"]) % num() for _ in range(n))

def decl():
    k = num()
    c = r.randrange(8)
    if c == 0: return "W a%d[n]; use(a%d[n-1]);" % (k, k)
    if c == 1: return "W a%d[n][n + %d];" % (k, r.randrange(2))
    if c == 2: return "D a%d[n * 2]; a%d[0].id = %d;" % (k, k, k)
    if c == 3: return "W a%d[%d]{%s};" % (k, r.randrange(3, 6), lst(r.randrange(0, 3)))
    if c == 4: return "W a%d[3][2]{{%s}%s};" % (k, lst(r.randrange(1, 3)), r.choice(["", ", {%s}" % lst(1)]))
    if c == 5: return "W* a%d = new W[n + 2]{%s}; delete[] a%d;" % (k, lst(r.randrange(0, 3)), k)
    # (Numbers only: clang 18 from C++17 on destroys the temporaries of a new array of rows after later statements.)
    if c == 6: return "W (*a%d)[2] = new W[n][2]{{%d}%s}; delete[] a%d;" % (k, num(), r.choice(["", ", {%d, %d}" % (num(), num())]), k)
    return "W t%d(%s);" % (k, arg())

def block(depth, loop):
    out = []
    for _ in range(r.randrange(1, 4)):
        c = r.randrange(10)
        if c < 4 or depth > 2: out.append(decl())
        elif c == 4: out.append("{ %s }" % block(depth + 1, loop))
        elif c == 5:
            i = "i%d" % num()
            out.append("for (int %s = 1; %s < %d; ++%s) { %s }" % (i, i, r.randrange(2, 5), i, block(depth + 1, i)))
        elif c == 6 and loop: out.append("if (%s == %d) %s;" % (loop, r.randrange(1, 3), r.choice(["break", "continue"])))
        elif c == 7:
            out.append("switch (n) { case 1: { %s } break; case 2: { %s } [[fallthrough]]; default: { %s } }" % (block(depth + 1, ""), block(depth + 1, ""), block(depth + 1, "")))
        elif c == 8 and r.randrange(2): out.append("if (n == %d) return;" % r.randrange(1, 4))
        elif c == 8:
            g = "g%d" % num()
            out.append("{ int %s = 0; %s_again: { %s if (++%s < 3) goto %s_again; } }" % (g, g, decl(), g, g))
        else: out.append("[&] { %s }();" % block(depth + 1, ""))
    return " ".join(out)

print('''extern "C" int printf(const char*, ...);
static int made, boom;
static void tick() { if (++made == boom) throw made; }
struct Tmp { int v; Tmp(int v) : v(v) { printf("Tmp %d\\n", v); } ~Tmp() { printf("~Tmp %d\\n", v); } };
struct W { int id; W() : id(0) { tick(); printf("W\\n"); } W(int v) : id(v) { tick(); printf("W %d\\n", v); }
  W(const Tmp& t) : id(t.v) { tick(); printf("W tmp %d\\n", id); } ~W() { printf("~W %d\\n", id); } };
struct D { int id = 5; ~D() { printf("~D %d\\n", id); } };
static void use(const W& w) { printf("use %d\\n", w.id); }''')
for f in range(count):
    print("static void f%d(int n) { %s }" % (f, block(0, "")))
print("int main() {")
for f in range(count):
    print('  for (boom = 1; boom < %d; boom += %d) { made = 0; printf("== %d %%d\\n", boom); try { f%d(%d); printf("end\\n"); } catch (int e) { printf("caught %%d\\n", e); } catch (...) { printf("bad\\n"); } }'
          % (r.randrange(8, 40), r.randrange(1, 4), f, f, r.randrange(1, 4)))
print("}")
