# block_constants.py SEED N: random classes and local constexpr variables of them; run() prints every member.
import random,sys
seed=int(sys.argv[1]); R=random.Random(seed)
PRE='''extern "C" int printf(const char*, ...);
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
constexpr int f(int k) { return ce() ? k * 2 + 1 : k; }
constexpr double fd(double k) { return ce() ? k * 2 : -k; }
constexpr const char* fs(int k) { return ce() ? "abcdefgh" + k % 8 : "rt"; }
static int gs[8]; static constexpr int gc[4] = {5, 6, 7, 8};
constexpr const int* fp(int k) { return ce() ? &gc[k % 4] : nullptr; }
int h; int nd; void out(long long v) { h = (int)((unsigned)h * 31u + (unsigned)v); printf("%d,", (int)v); }
void out(const char* s) { printf("%s,", s ? s : "-"); } void out(const int* p) { printf("p%d,", p ? *p : -1); }
void out(double d) { printf("%g,", d); } void out(int v) { out((long long)v); } void out(bool v) { out((long long)v); } void out(unsigned char v) { out((long long)v); } void out(short v) { out((long long)v); } void out(float v) { out((double)v); }
'''
SC=[('int','f(%d)'),('short','(short)f(%d)'),('unsigned char','(unsigned char)f(%d)'),('long long','f(%d) * 5000000000ll'),('double','fd(%d)'),('float','(float)fd(%d)'),('bool','ce() || %d > 99'),('const char*','fs(%d)'),('const int*','fp(%d)')]
def gen(R):
    o=[PRE]; cls=[]  # (name, kind, ctor)
    def val(t,x=None):
        k=R.randrange(9) if x is None else x
        for n,e in SC:
            if n==t: return e.replace('%d',str(k))
        return mk(t)
    kinds={}
    def mk(t):
        k=kinds[t]
        if k[0]=='ctor': return R.choice([f'{t}({R.randrange(9)})',f'{t}{{{R.randrange(9)}}}',f'{t}()',f'make{t}({R.randrange(9)})'])
        ms=k[1]; n=R.randint(0,len(ms)); 
        return t+'{'+', '.join(init(mt,arr) for mt,arr in ms[:n])+'}'
    def init(mt,arr):
        if arr: return '{'+', '.join(val(mt) for _ in range(R.randint(0 if mt not in kinds else 1,arr)))+'}'
        return val(mt)
    for ci in range(R.randint(2,5)):
        c=f'C{ci}'; ms=[]
        for i in range(R.randint(1,4)):
            mt=R.choice([n for n,_ in SC]) if not cls or R.random()<.65 else R.choice(cls)
            ms.append((mt,R.choice([0,0,0,2,3]) ))
        agg=R.random()<.4; base=R.choice(cls) if cls and R.random()<.3 and not agg else None
        virt=not agg and R.random()<.2; dt=not agg and R.random()<.3
        s=f'struct {c}'+(f' : {base}' if base else '')+' { '
        for i,(mt,arr) in enumerate(ms):
            s+=f'{mt} m{i}'+(f'[{arr}]' if arr else '')
            if R.random()<.4 or (not agg): 
                s+=' = '+init(mt,arr) if (mt in kinds and not arr) or arr==0 else init(mt,arr) if False else '{'+init(mt,arr)[1:-1]+'}'
            s+='; '
        if not agg:
            body=''
            nums=[i for i,(mt,arr) in enumerate(ms) if mt=='int' and not arr]
            if nums: body=f'm{nums[0]} += f(k);'
            inits=[f'{base}(k + 1)'] if base and kinds[base][0]=='ctor' else []
            s+=f'constexpr {c}(int k = {R.randrange(9)})'+(' : '+', '.join(inits) if inits else '')+f' {{ {body} (void)k; }} '
        if dt: s+=f'constexpr ~{c}() {{ if (!ce()) ++nd; }} '
        if virt: s+='constexpr virtual int vf() const { return f(%d); } '%R.randrange(9)
        s+='void show() const { '+(f'{base}::show(); ' if base else '')
        for i,(mt,arr) in enumerate(ms):
            one=(f'x.show();' if mt in kinds else 'out(x);')
            if arr: s+=f'for (const auto& x : m{i}) {one} '
            else: s+=f'{{ const auto& x = m{i}; {one} }} '
        if virt: s+='out(vf()); '
        s+='} };'
        o.append(s); cls.append(c); kinds[c]=('agg',ms) if agg else ('ctor',ms)
        if not agg: o.append(f'constexpr {c} make{c}(int k) {{ return {c}(k + 1); }}')
    o.append('template <class T> void tmpl() { constexpr T t{}; t.show(); constexpr T a[2] = {}; a[1].show(); }')
    o.append('int run() {')
    for i in range(6):
        r=R.random(); t=R.choice(cls) if R.random()<.7 else R.choice([n for n,_ in SC]); show=(lambda e:f'{e}.show();') if t in kinds else (lambda e:f'out({e});')
        t2=t+(' const' if t.endswith('*') and False else '')
        if r<.35: s=f'constexpr {t} v = {val(t)}; {show("v")}'
        elif r<.55: n=R.randint(1,4); s=f'constexpr {t} v[{n}] = {{{", ".join(val(t) for _ in range(R.randint(1,n)))}}}; for (const auto& x : v) {show("x")}'
        elif r<.65: s=f'constexpr {t} v[2][2] = {{{{{val(t)}}}, {{{val(t)}, {val(t)}}}}}; for (const auto& y : v) for (const auto& x : y) {show("x")}'
        elif r<.75: s=f'for (int i = 0; i < 2; ++i) {{ constexpr {t} v = {val(t)}; if (i) continue; {show("v")} }}'
        elif r<.85: s=f'auto l = [&] {{ constexpr {t} v = {val(t)}; {show("v")} }}; l();'
        elif r<.93: s=f'tmpl<{R.choice(cls)}>();'
        else: s=f'const {t} v = {val(t)}; (void)v;'
        o.append(f'  {{ {s} }} printf("|");')
    o.append('  printf("%d %d", h, nd); return 0; }')
    return '\n'.join(o)+'\n'
for i in range(int(sys.argv[2])):
    print(f'%% {seed}_{i}'); print(gen(random.Random(seed*1000+i)))
