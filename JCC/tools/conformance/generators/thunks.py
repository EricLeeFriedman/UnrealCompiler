# thunks.py SEED COUNT: two files of one program that share class hierarchies: virtual functions with covariant returns through
# second and virtual bases, virtual destructors, constructors that call virtual functions (vtordisp), dynamic_cast and
# pointers to virtual members. A class's members, its maker and its users are each defined in either file.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
namespace std { class type_info; }
'''


def hierarchy(r):
    """Classes as lists of (base, virtual): no class has a base twice over."""
    classes = []  # (bases, virtual base set, nonvirtual subobjects as a list)
    for i in range(r.randint(3, 7)):
        for _ in range(20):
            picked = r.sample(range(i), min(i, r.choice([0, 1, 1, 2, 2, 3])))
            bases = [(b, r.random() < .4) for b in picked]
            vbases, subs = set(), []
            for b, virt in bases:
                bb, bsubs = classes[b][1], classes[b][2]
                vbases |= bb
                if virt:
                    vbases.add(b)  # (its own non-virtual part is there once, with it: below)
                else:
                    subs += [b] + bsubs
            total = list(subs)
            for v in vbases:
                total += [v] + classes[v][2]
            if len(total) == len(set(total)):
                break
        else:
            bases, vbases, subs = [], set(), []
        classes.append((bases, vbases, subs))
    return classes


def all_bases(classes, i):
    out = set()
    for b, _ in classes[i][0]:
        out |= {b} | all_bases(classes, b)
    return out


def clang_is_wrong(classes):
    """A virtual base that has, not virtually, a base with virtual bases of its own: clang 20.1.8's object reads a member of
    such a base as 0 through a vtordisp (seed 3504 s19 before this was left out). Ours reads what was stored."""
    def carries(x):
        return any(not v and (classes[y][1] or carries(y)) for y, v in classes[x][0])
    return any(v and carries(b) for bases, _, _ in classes for b, v in bases)


def prog(seed):
    r = random.Random(seed)
    common, a, b, main = [], [], [], []
    for h in range(r.randint(1, 2)):
        classes = hierarchy(r)
        while clang_is_wrong(classes):
            classes = hierarchy(r)
        names = [f'K{h}_{i}' for i in range(len(classes))]
        vdtor = r.random() < .8
        covariant = r.random() < .7
        ctor_calls = r.random() < .5
        has = []  # the functions each class has
        for i, (bases, _, _) in enumerate(classes):
            n = names[i]
            inherited = set()
            for bb, _ in bases:
                inherited |= has[bb]
            own = {f for f in range(3) if len(bases) == 0 and r.random() < .5}
            funs = inherited | own | ({0} if not inherited else set())
            has.append(funs)
            decl = [f'int m{i} = {10 * (h + 1) + i};']
            if r.random() < .2:
                decl.insert(0, f'char pad{i}[{r.choice([1, 3, 7, 17])}];')
            defs = []
            override = len(bases) >= 2 or r.random() < .7
            for f in sorted(funs):
                if not (override or f in own or f not in inherited):
                    continue
                decl.append(f'virtual int f{f}(int x);')
                defs.append(f'int {n}::f{f}(int x) {{ return printf("{n}::f{f}(%d,%d) ", x, m{i}); }}')
            if covariant:
                decl.append(f'virtual {n}* self();')
                defs.append(f'{n}* {n}::self() {{ printf("self{n} %d ", m{i}); return this; }}')
            body = f'f{min(funs)}({i});' if ctor_calls else ''
            decl.append(f'{n}();')
            defs.append(f'{n}::{n}() {{ {body} }}')
            if vdtor:
                decl.append(f'virtual ~{n}();')
                defs.append(f'{n}::~{n}() {{ printf("~{n} %d ", m{i}); {body} }}')
            if r.random() < .2:
                decl.append(f'virtual int own{i}() {{ return printf("own{i} %d ", m{i}); }}')
            heads = ', '.join(f'{"virtual " if v else ""}{names[bb]}' for bb, v in bases)
            common.append(f'struct {n}{" : " + heads if heads else ""} {{ {" ".join(decl)} }};')
            for d in defs:
                r.choice([a, b]).append(d)
        for i, n in enumerate(names):
            ups = sorted(all_bases(classes, i)) + [i]
            maker, user = (a, b) if r.random() < .5 else (b, a)
            common.append(f'{n}* make_{n}(); void use_{n}();')
            maker.append(f'{n}* make_{n}() {{ return new {n}; }}')
            lines = [f'printf("\\n{n}: ");']
            for u in ups:
                un = names[u]
                lines.append(f'{{ {un}* p = make_{n}(); printf("| ");')
                for f in sorted(has[u]):
                    lines.append(f'p->f{f}({u});')
                    if not classes[u][1]:  # (no virtual base: the member converts to this class's pointer)
                        lines.append(f'int ({un}::*q{f})(int) = &{un}::f{f}; (p->*q{f})({u + 1});')
                if covariant:
                    lines.append(f'{un}* s = p->self(); printf("%d %d ", s->m{u}, s == p);')
                lines.append(f'printf("%d ", dynamic_cast<{n}*>(p) != nullptr);')
                other = r.choice(names)
                lines.append(f'printf("%d ", dynamic_cast<{other}*>(p) != nullptr);')
                lines.append(f'void* whole = dynamic_cast<void*>(p); printf("%d ", (int)((char*)p - (char*)whole));')
                if vdtor:
                    lines.append('delete p;')
                lines.append('}')
            user.append(f'void use_{n}() {{ {" ".join(lines)} }}')
            main.append(f'use_{n}();')
    return PRE + '\n'.join(common) + '\n%%A\n' + '\n'.join(a) + '\n%%B\n' + '\n'.join(b) + '\nint main() { ' + ' '.join(main) + ' printf("\\n"); return 0; }\n'


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% s{i}')
        print(prog(seed * 100000 + i))


if __name__ == '__main__':
    main()
