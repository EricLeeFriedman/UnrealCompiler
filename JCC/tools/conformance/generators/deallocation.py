# deallocation.py SEED COUNT: which "operator new" and "operator delete" an expression calls, and with what: a class's own and the global ones,
# with a size, an alignment or a tag beside, templates, deleted and protected ones, the destroying delete, inherited from one or two bases,
# chosen by a virtual destructor, in "delete", "delete[]", "::delete" and where a constructor throws. What is not valid is asked first.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...); using size_t = decltype(sizeof 0);
namespace std { enum class align_val_t : size_t {}; struct destroying_delete_t { explicit destroying_delete_t() = default; }; struct nothrow_t { explicit nothrow_t() = default; }; }
inline const std::nothrow_t nothrow{}; struct Tag { int t; }; struct Sub : Tag {};
inline bool fail = false; inline char* room() { alignas(64) static char all[1 << 20]; static size_t used = 0; used = (used + 128 * 8) % (1 << 19); return all + used; }
inline void* got(const char* who, size_t n, size_t al = 0, int more = 0) { printf("%s(%d,%d,%d) ", who, static_cast<int>(n), static_cast<int>(al), more); return room(); }
inline void gone(const char* who, size_t n = 0, size_t al = 0, int more = 0) { printf("~%s(%d,%d,%d) ", who, static_cast<int>(n), static_cast<int>(al), more); }
'''
# (the parameters after the first, what is told of them)
NEW = [('', ''), (', std::align_val_t a', ', size_t(a)'), (', Tag t', ', 0, t.t'), (', const std::nothrow_t&', ', 0, 5'), (', int k, double d = 2', ', 0, k'), (', std::align_val_t a, Tag t', ', size_t(a), t.t'), (', void* p', ', 0, p != nullptr'), (', long k', ', 0, int(k) + 50')]
DEL = [('', ''), (', size_t n', ', n'), (', std::align_val_t a', ', 0, size_t(a)'), (', size_t n, std::align_val_t a', ', n, size_t(a)'), (', Tag t', ', 0, 0, t.t'), (', const std::nothrow_t&', ', 0, 0, 5'), (', int k, double d', ', 0, 0, k'),
       (', std::align_val_t a, Tag t', ', 0, size_t(a), t.t'), (', void* p', ', 0, 0, 9'), (', long k', ', 0, 0, int(k) + 50'), (', unsigned k', ', 0, 0, int(k) + 70')]
WAYS = [  # (what is done, what is asked first)
    ('T* p = new T; delete p;', 'delete new T'), ('T* p = new T(1); delete p;', 'delete new T(1)'), ('T* p = new T[3]; delete[] p;', 'delete[] new T[3]'), ('T* p = new T[n]{}; delete[] p;', 'delete[] new T[3]{}'),
    ('T* p = new (Tag{4}) T; delete p;', 'delete new (Tag{4}) T'), ('T* p = new (nothrow) T; delete p;', 'delete new (nothrow) T'), ('T* p = new (7) T; delete p;', 'delete new (7) T'), ('T* p = new (7, 2.5) T[2]; delete[] p;', 'delete[] new (7, 2.5) T[2]'),
    ('T* p = ::new T; ::delete p;', '::delete ::new T'), ('T* p = ::new T[2]; ::delete[] p;', '::delete[] ::new T[2]'), ('T* p = new (std::align_val_t(64)) T; delete p;', 'delete new (std::align_val_t(64)) T'), ('T* p = new (std::align_val_t(64)) T[2]; delete[] p;', 'delete[] new (std::align_val_t(64)) T[2]'),
    ('T* p = new (std::align_val_t(64), Tag{3}) T; delete p;', 'delete new (std::align_val_t(64), Tag{3}) T'), ('T* p = new (Sub{{6}}) T; ::delete p;', '::delete new (Sub{{6}}) T'), ('const T* p = new const T(2); delete p;', 'delete new const T(2)'),
    ('using A = T[2]; T* p = new A; delete[] p;', 'delete[] new T[2]'), ('T* p = new T[2][3] ? nullptr : nullptr; delete p;', 'delete new T[2][3], delete static_cast<T*>(nullptr)'), ('T* p = new T[0]; delete[] p;', 'delete[] new T[0]'),
    ('T* p = new T; p->~T(); T::operator delete(p);', 'T::operator delete(new T)'), ('T::operator delete[](T::operator new[](24), size_t(24));', 'T::operator delete[](T::operator new[](24), size_t(24))'),
]
THROWS = [('new T(-1)', 'new T(-1)'), ('new T[2]{1, -1}', 'new T[2]{1, -1}'), ('new (Tag{4}) T(-1)', 'new (Tag{4}) T(-1)'), ('new (nothrow) T(-1)', 'new (nothrow) T(-1)'), ('new (7) T(-1)', 'new (7) T(-1)'), ('new (7, 2.5) T(-1)', 'new (7, 2.5) T(-1)'), ('::new T(-1)', '::new T(-1)'),
          ('new (std::align_val_t(64)) T(-1)', 'new (std::align_val_t(64)) T(-1)'), ('new (Tag{4}) T[2]{1, -1}', 'new (Tag{4}) T[2]{1, -1}'), ('new (Sub{{6}}) T(-1)', 'new (Sub{{6}}) T(-1)')]


class Gen:
    def __init__(self, seed):
        self.r = random.Random(seed)

    def operators(self, who, owner, few):
        """Operators new and delete of a class, or of the global namespace (owner None)"""
        r, out = self.r, []
        for array in ('', '[]'):
            if owner and r.random() < .35: continue
            name = who + ('a' if array else '')
            static = 'static ' if owner else ''
            news = r.sample(NEW, r.randint(1, few)) if owner else [NEW[i] for i in (0, 1, 2, 3, 4)]
            if owner and NEW[0] not in news and r.random() < .8: news.append(NEW[0])
            dels = r.sample(DEL, r.randint(1, few)) if owner else [DEL[i] for i in range(1, 7)]
            if owner and not set(dels) & set(DEL[:4]) and r.random() < .8: dels.append(r.choice(DEL[:4]))
            names = {p for p, _ in news}
            if ', int k, double d = 2' in names: news = [x for x in news if x[0] != ', long k' or r.random() < .2]
            for p, told in news:
                body = '{ return got("%s", n%s); }' % (name, told)
                if owner and r.random() < .04: body = '= delete;'
                out.append('%svoid* operator new%s(size_t n%s)%s %s' % (static, array, p, ' noexcept' if 'nothrow' in p or 'void*' in p else '', body))
            for p, told in dels:
                # ("void* p" is the first parameter: the placement one is called q.)
                body = '{ gone("%s"%s); }' % (name, told)
                if owner and r.random() < .04: body = '= delete;'
                rest = p.replace('void* p', 'void* q')
                out.append('%svoid operator delete%s(void* p%s)%s %s' % (static, array, rest, ' noexcept' if r.random() < .7 or not owner else ' noexcept(false)', body))
            if owner and not array and r.random() < .2:
                more, told = r.choice([('', ''), (', size_t n', ', n'), (', std::align_val_t a', ', 0, size_t(a)'), (', size_t n, std::align_val_t a', ', n, size_t(a)')])
                out.append('static void operator delete(%s* p, std::destroying_delete_t%s) { gone("%sdd"%s); p->~%s(); }' % (owner, more, name, told, owner))
            if owner and r.random() < .15: out.append('template <class X> static void* operator new%s(size_t n, X x) { return got("%st", n, sizeof(X)); }' % (array, name))
            if owner and r.random() < .15: out.append('template <class X> static void operator delete%s(void* p, X x) { gone("%st", sizeof(X)); }' % (array, name))
        r.shuffle(out)
        return out

    def program(self):
        r = self.r
        out = [PRE] + self.operators('g', None, 0)
        names, polymorphic, above = [], set(), {}
        for i in range(r.randint(3, 5)):
            c = 'C%d' % i
            bases = r.sample(names, min(len(names), r.choice([0, 0, 1, 1, 2])))
            body = self.operators(c.lower(), c, 3) if r.random() < .75 else []
            if bases and r.random() < .15: body.append('using %s::operator %s;' % (bases[0], r.choice(['new', 'delete', 'delete[]'])))
            if r.random() < .12 and body: body.insert(r.randint(0, len(body)), r.choice(['protected:', 'private:']))
            virtual = r.random() < .35
            if virtual: polymorphic.add(c)
            above[c] = set(bases).union(*(above[b] for b in bases))
            if set(bases) & polymorphic: polymorphic.add(c)
            body.append('public: int v%d[%d] = {}; %s(int k = 0) { printf("+%d "); if (k < 0) throw 5; }' % (i, r.choice([1, 1, 2, 9]), c, i))
            if virtual or r.random() < .6: body.append('%s~%s() { printf("-%d "); }' % ('virtual ' if virtual else '', c, i))
            if c in polymorphic:  # (its destructor looks for the operator delete: not one that is deleted or kept from it)
                body = [x for x in body if not ('operator delete(' in x and '= delete' in x)]
                if len(bases) > 1 and not any('operator delete(' in x for x in body): bases, above[c] = bases[:1], {bases[0]} | above[bases[0]]
            out.append('struct %s%s%s { %s };' % (r.choice(['', '', '', 'alignas(32) ', 'alignas(16) ']), c, ' : ' + ', '.join((('virtual ' if r.random() < .25 else '') + b) for b in bases) if bases else '', ' '.join(body)))
            names.append(c)
        out.append('template <class T> void ways(int n) {')
        for run, asked in r.sample(WAYS, 14):
            asked = ' '.join(x.strip() + ';' for x in asked.split(', delete s')[:1])
            out.append('    if constexpr (requires { %s }) { %s printf("%%d\\n", %s); } else printf("-\\n");' % (asked, run.replace('T* p = new T[2][3] ? nullptr : nullptr; delete p;', 'T (*p)[3] = new T[2][3]; delete[] p;'), 'noexcept(%s)' % asked.rstrip('; ') if 'operator' not in asked else '3'))
        for run, asked in r.sample(THROWS, 6):
            out.append('    if constexpr (requires { %s; }) { try { (void)(%s); printf("made\\n"); } catch (int k) { printf("caught %%d\\n", k); } } else printf("-\\n");' % (asked, run))
        out.append('}')
        out.append('template <class B, class D> void through() { if constexpr (requires { delete static_cast<B*>(new D); } && __is_convertible(D*, B*)) { B* b = new D; delete b; } printf("|\\n"); if constexpr (requires { ::delete static_cast<B*>(::new D); } && __is_convertible(D*, B*)) { B* b = ::new D; ::delete b; } printf("|\\n"); }')
        calls = ['printf("%s:\\n"); ways<%s>(3);' % (c, c) for c in names]
        calls += ['through<%s, %s>();' % (b, d) for d in names for b in names if b in above[d] and b in polymorphic]
        out.append('int run() { %s return 0; }' % ' '.join(calls))
        return '\n'.join(out)


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for k in range(first, first + count): print('%%%% s%d\n%s' % (k, Gen(k).program()))
