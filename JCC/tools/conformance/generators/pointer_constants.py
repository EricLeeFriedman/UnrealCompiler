# pointer_constants.py SEED N: constexpr functions that give pointers into variables whose values are not constants, asked for by constexpr variables of a block
import random,sys
seed=int(sys.argv[1]); N=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...);
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
struct B { int x, y; }; struct D : B { short s[3]; int z; B in; }; struct E2 { char c; }; struct F2 : E2, B { long long l; };
int num = 9; int arr[6] = {1, 2, 3, 4, 5, 6}; double ds[4] = {1.5, 2.5, 3.5, 4.5}; int rows[3][2] = {{1, 2}, {3, 4}, {5, 6}}; char chars[] = "abcdef";
D dd[3] = {{{1, 2}, {3, 4, 5}, 6, {7, 8}}, {{11, 12}, {13, 14, 15}, 16, {17, 18}}, {{21, 22}, {23, 24, 25}, 26, {27, 28}}}; F2 ff[2] = {{{'p'}, {31, 32}, 33}, {{'q'}, {41, 42}, 43}};
int f0() { return 100; } int f1() { return 200; } struct H { static int st[3]; }; int H::st[3] = {51, 52, 53};
'''
ROOT=0
P={'int*':[('arr',6),('H::st',3),('&num',1),('rows[1]',2),('&dd[1].x',1),('&dd[2].in.y',1),('&dd[0].z',1),('&ff[1].y',1)],'double*':[('ds',4)],'char*':[('chars',7)],'D*':[('dd',3),('&dd[1]',2)],'B*':[('dd',1),('&dd[2]',1),('&dd[1].in',1),('&dd[0]',1)],'F2*':[('ff',2)],'int (*)()':[('f0',0),('&f1',0)],'short*':[('dd[1].s',3)]}
SHOW={'int*':'printf("%d ", *{e});','double*':'printf("%g ", *{e});','char*':'printf("%c ", *{e});','D*':'printf("%d %d ", {e}->z, {e}->in.x);','B*':'printf("%d ", {e}->y);','F2*':'printf("%lld ", {e}->l);','int (*)()':'printf("%d ", {e}());','short*':'printf("%d ", *{e});'}
def gen(R):
    o=[PRE]; run=[]
    def decl(t,n): return t.replace('(*)',f'(*{n})') if '(*)' in t else f'{t} {n}'
    o.append('using Fn = int (*)();')
    def ptr(t):
        b,n=R.choice(P[t])
        if n<2 or b.startswith('&') and n<2: return b,n,0
        k=R.randrange(n)
        # rebuilt some ways
        w=R.randrange(5); f=R.randrange(n)
        e=[f'{b} + {k}',f'{k} + {b}',f'&({b})[{k}]' if not b.startswith('&') else f'{b} + {k}',f'({b} + {f}) + ({k} - {f})',f'({b} + {n}) - {n-k}'][w]
        return e,n,k
    for i in range(R.randint(4,8)):
        t=R.choice(list(P)); T='Fn' if '(*)' in t else t; e,n,k=ptr(t); e2,_,_=ptr(t); how=R.randrange(5)
        body={0:f'return ce() ? {e} : {e2};',1:f'if (ce()) return {e}; return {e2};',2:f'{T} p = {e}; if (!ce()) p = {e2}; return p;',3:f'{T} p = ce() ? {e} : {e2}; {T} q = p; return q;',4:f'const {T.replace("*"," *",1) if False else T} r = {e}; return ce() ? r : {e2};' if False else f'return {e};'}[how]
        o.append(f'constexpr {T} g{i}() {{ {body} }}')
        pre=R.choice(['constexpr','constexpr','static constexpr','constexpr']); form=R.choice([f'= g{i}()',f'(g{i}())',f'{{g{i}()}}'])
        s=f'{{ {pre} {T} v{form if form[0]!="=" else " "+form}; '+SHOW[t].replace('{e}','v')
        if t!='int (*)()' and R.random()<.3: s+=f' constexpr const {T} w = v; ' if False else ' '
        if R.random()<.25: s+=f' constexpr {T} a[2] = {{g{i}(), {e2}}}; '+SHOW[t].replace('{e}','a[0]')+SHOW[t].replace('{e}','a[1]')
        if R.random()<.2 and t!='int (*)()': s+=f' constexpr long long df = g{i}() - g{i}(); constexpr bool eq = g{i}() == ({e}), nn = g{i}() != nullptr; printf("%lld %d %d ", df, eq, nn);'
        run.append(s+' }')
        if R.random()<.3: o.append(f'{T} gv{i} = g{i}();'); run.append(SHOW[t].replace('{e}',f'gv{i}'))
    return '\n'.join(o)+'\nint run() {\n'+'\n'.join(run)+'\nprintf("\\n"); return 0; }'
for i in range(N): print(f'%% {seed}_{i}\n'+gen(random.Random(seed*7919+i)))
