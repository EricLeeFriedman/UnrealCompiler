# throws.py SEED COUNT: exceptions that cross files of one program: thrown by value, reference and pointer in one file, caught
# by a base (second and virtual ones) in the other, rethrown back, through frames of both that have destructors.
import random, sys
from thunks import PRE, hierarchy, all_bases


def prog(seed):
    r = random.Random(seed)
    classes = hierarchy(r)
    names = [f'E{i}' for i in range(len(classes))]
    common = ['struct G { int id; G(int i) : id(i) {} ~G() { printf("~G%d ", id); } };']
    a, b, main = [], [], []
    for i, (bases, _, _) in enumerate(classes):
        n = names[i]
        heads = ', '.join(f'{"virtual " if v else ""}{names[x]}' for x, v in bases)
        polymorphic = i == 0 or r.random() < .5
        decl = [f'int m{i} = {10 + i};', f'{n}();', f'{n}(const {n}&);', f'~{n}();']
        if polymorphic:
            decl.append(f'virtual int who{i}() {{ return {100 + i}; }}')
        common.append(f'struct {n}{" : " + heads if heads else ""} {{ {" ".join(decl)} }};')
        inits = ', '.join([f'{names[x]}(o)' for x in sorted(all_bases(classes, i)) if x in classes[i][1] or any(x == y for y, _ in bases)] + [f'm{i}(o.m{i} + 100)'])
        for d in (f'{n}::{n}() {{}}', f'{n}::{n}(const {n}& o) : {inits} {{ printf("copy{n} "); }}', f'{n}::~{n}() {{ printf("~{n}.%d ", m{i}); }}'):
            r.choice([a, b]).append(d)
    for k in range(r.randint(3, 7)):
        t = r.randrange(len(classes))
        n = names[t]
        c = r.choice(sorted(all_bases(classes, t)) + [t])
        cn = names[c]
        how = r.choice(['value', 'value', 'pointer', 'local', 'temporary'])
        catch = r.choice([f'const {cn}&', f'{cn}&', f'{cn}' if c == t else f'{cn}&', f'{cn}&'])
        # (A base caught by value is copied by its copy constructor. clang 20.1.8 copies the bytes there where the throwing file is
        # its own, so only the thrown class itself is caught by value here.)
        if how == 'pointer':
            catch = r.choice([f'{cn}*', 'void*', f'const {cn}*'])
        thrower, catcher = (a, b) if r.random() < .5 else (b, a)
        throw = {'value': f'throw {n}();', 'temporary': f'throw {n}({n}());', 'local': f'{n} v; v.m{t} += 1; throw v;', 'pointer': f'static {n} keep; throw &keep;'}[how]
        common.append(f'void thrower{k}(int); void middle{k}(int); void catcher{k}();')
        thrower.append(f'void thrower{k}(int d) {{ G g({k}); if (d) thrower{k}(d - 1); else {{ {throw} }} }}')
        catcher.append(f'void middle{k}(int d) {{ G g({k + 20}); try {{ thrower{k}(d); }} catch ({catch} e) {{ G h({k + 40}); ' +
                       ('printf("got "); ' if catch == 'void*' else f'printf("got %d ", e{"->" if "*" in catch else "."}m{c}); ') +
                       (f'e{"->" if "*" in catch else "."}m{c} += 7; ' if 'const' not in catch and catch != 'void*' else '') + 'throw; } }')
        second = r.choice(['...', f'const {cn}&' if how != 'pointer' else f'{cn}*'])
        body = 'printf("end%d ", e.m%d); ' % (k, c) if second.startswith('const') else (f'printf("end{k} %d ", e->m{c}); ' if second != '...' else f'printf("end{k} "); ')
        thrower.append(f'void catcher{k}() {{ G g({k + 60}); try {{ middle{k}({r.randint(0, 3)}); }} catch ({second}{" e" if second != "..." else ""}) {{ {body}}} printf("\\n"); }}')
        main.append(f'catcher{k}();')
    return PRE + '\n'.join(common) + '\n%%A\n' + '\n'.join(a) + '\n%%B\n' + '\n'.join(b) + '\nint main() { ' + ' '.join(main) + ' return 0; }\n'


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% s{i}')
        print(prog(seed * 100000 + i))


if __name__ == '__main__':
    main()
