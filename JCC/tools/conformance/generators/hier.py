# hier.py SEED COUNT: random class hierarchies (multiple, virtual, repeated bases, covariant returns, virtual
# destructors) used across two halves: virtual calls, dynamic_cast, typeid, member pointers, and throws caught in the other half.
import random, sys

PRE = '''typedef unsigned long long u64;
extern "C" int printf(const char*, ...);
extern "C" int strcmp(const char*, const char*);
namespace std { class type_info { public: virtual ~type_info(); const char* name() const noexcept; bool operator==(const type_info&) const noexcept; }; }
'''


def prog(seed):
    r = random.Random(seed)
    N = r.randint(3, 8)
    bases, L = [], []
    anc = []  # per class: {ancestor: count of subobjects}, virtual ones apart
    nv, vs = [], []
    for i in range(N):
        bs = []
        if i:
            for b in r.sample(range(i), min(i, r.choice([0, 1, 1, 2, 2, 3]))):
                bs.append((b, r.random() < .4))
        bases.append(bs)

        def subs(j):
            out, v = [j], set()
            for b, virt in bases[j]:
                o, w = subs(b)
                v |= w
                if virt:
                    v.add(b)
                    v |= set(o)
                else:
                    out += o
            return out, v
        # a direct base that is also an indirect one cannot be named: leave such a base out
        while True:
            own = []
            for b, virt in bases[i]:
                o, w = subs(b)
                own.append((b, set(o[1:]) | w))
            bad = [k for k, (b, _) in enumerate(own) if any(b in s for n, (_, s) in enumerate(own) if n != k)]
            if not bad:
                break
            bases[i].pop(bad[0])
        nv.append(subs(i))
    classes = []
    for i in range(N):
        bs = bases[i]
        head = f'struct C{i}' + (' : ' + ', '.join(('virtual ' if v else '') + f'C{b}' for b, v in bs) if bs else '')
        mems = [f'int d{i} = {i * 11 + 1};']
        if r.random() < .3:
            mems.append(f'char e{i} = {i};')
        if r.random() < .2:
            mems.append(f'double w{i} = {i}.5;')
        classes.append((head, mems))
    # virtual functions: f (overridden by many), self (covariant), g per class
    for i in range(N):
        head, mems = classes[i]
        o, v = nv[i]
        allb = set(o[1:]) | v
        fs = []
        # a class with two bases that bring f must override it
        if not bases[i] or len(bases[i]) > 1 or r.random() < .6:
            fs.append(f'virtual int f(int a);')
            fs.append(f'virtual C{i}* self();')
        if r.random() < .4:
            fs.append(f'virtual u64 g{i}(int a);')
        fs.append(f'virtual ~C{i}();')
        fs.append(f'int m{i}(int a);')
        L.append(f'{head} {{ {" ".join(mems)} {" ".join(fs)} }};')
        classes[i] = (head, mems, fs)

    def total(i, x):
        o, v = nv[i]
        return o.count(x) + (1 if x in v else 0)
    A, B, decls = ['int order;'], [], ['extern int order;']
    for i in range(N):
        _, _, fs = classes[i]
        for d in fs:
            if 'int f(' in d:
                A.append(f'int C{i}::f(int a) {{ return a * 100 + d{i} + {i}; }}')
            if 'self()' in d:
                A.append(f'C{i}* C{i}::self() {{ d{i} += 1; return this; }}')
            if f'g{i}(' in d:
                A.append(f'u64 C{i}::g{i}(int a) {{ return d{i} * 1000 + a; }}')
        A.append(f'C{i}::~C{i}() {{ order = order * 31 + {i + 1}; }}')
        A.append(f'int C{i}::m{i}(int a) {{ return d{i} * 7 + a; }}')
    for i in range(N):
        o, v = nv[i]
        uniq = sorted(x for x in set(o) | v if total(i, x) == 1)
        decls.append(f'void with{i}(void (*use)(C{i}&)); void toss{i}(int how);')
        A.append(f'void with{i}(void (*use)(C{i}&)) {{ order = 0; {{ C{i} c; use(c); }} printf("dtor %d\\n", order); }}')
        A.append(f'void toss{i}(int how) {{ C{i} c; c.d{i} = 500 + how; if (how == 0) throw c; static C{i} s; if (how == 1) throw &s; throw {i} + 40; }}')
        body = []
        for x in uniq:
            body.append(f'{{ C{x}& b = c; printf("up{x} %lld %d %d\\n", (long long)((char*)&b - (char*)&c), b.d{x}, b.m{x}(2));')
            if any('int f(' in d for k in ([x] + sorted(set(nv[x][0]) | nv[x][1])) for d in classes[k][2]):
                body.append(f' printf("f %d %d\\n", b.f(3), b.self()->f(1));')
                if any('int f(' in d for d in classes[x][2]):
                    body.append(f' int (C{x}::*pf)(int) = &C{x}::f; printf("pf %d\\n", (b.*pf)(5));')
            body.append(f' int (C{x}::*pm)(int) = &C{x}::m{x}; int C{x}::* pd = &C{x}::d{x}; printf("mp %d %d\\n", (b.*pm)(1), b.*pd);')
            for y in range(N):
                body.append(f' {{ C{y}* q = dynamic_cast<C{y}*>(&b); printf("dc{x}{y} %d\\n", q ? q->d{y} : -1); }}')
            body.append(f' printf("ti %d %lld\\n", (int)(&typeid(b) == &typeid(c)), (long long)((char*)dynamic_cast<void*>(&b) - (char*)&c)); }}')
        catches = ''.join(f' catch (C{x}& e) {{ printf("ref{x} %d\\n", e.d{x}); }}' for x in uniq if r.random() < .3)
        vals = ''.join(f' catch (C{x} e) {{ printf("val{x} %d\\n", e.d{x}); }}' for x in uniq if r.random() < .15)
        ptrs = ''.join(f' catch (C{x}* e) {{ printf("ptr{x} %d\\n", e->d{x}); }}' for x in uniq if r.random() < .3)
        B.append(f'void use{i}(C{i}& c) {{ ' + ''.join(body) + ' }')
        B.append(f'struct hold{i} {{ C{i} c; void go() {{ '+wh(i)+''.join(body)+f' }} }}; void whole{i}() {{ C{i} c; '+wh(i)+''.join(body)+f' hold{i} h; h.go(); }}')
        B.append(f'void run{i}() {{ whole{i}(); with{i}(use{i}); for (int how = 0; how < 3; ++how) {{ try {{ toss{i}(how); }}{catches}{vals}{ptrs} catch (int n) {{ printf("int %d\\n", n); }} catch (...) {{ printf("other\\n"); }} }} printf("after %d\\n", order); }}')
    com = PRE + '\n'.join(L + decls) + '\n'
    return f'%% s{seed}\n{com}%%A\n' + '\n'.join(A) + '\n%%B\n' + '\n'.join(B) + '\nint main() {\n' + ''.join(f'  run{i}();\n' for i in range(N)) + '  return 0;\n}\n'


def wh(i): return ' printf("w %d %d %d\\n", c.f(3), c.self()->f(1), (c).self()->f(2) + c.f(9));'


seed, count = int(sys.argv[1]), int(sys.argv[2])
for s in range(seed, seed + count):
    print(prog(s), end='')
