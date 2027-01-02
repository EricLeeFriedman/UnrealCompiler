"""Writes programs for run.py: several short functions, each using a part of the standard library in a way drawn at
random, some as templates of the program's own, all printing what they compute. program(seed) is one file's text."""

import random

HEADERS = """algorithm any array bit bitset charconv chrono compare concepts coroutine deque exception expected format
forward_list functional initializer_list iterator list map mdspan memory numeric optional queue ranges set span stack
stdexcept string string_view tuple type_traits unordered_map unordered_set utility variant vector""".split()

PRELUDE = """extern "C" int printf(const char*, ...);
namespace rg = std::ranges;
namespace rv = std::views;
typedef long long i64; typedef unsigned u32; typedef unsigned char u8; typedef signed char i8; typedef unsigned short u16; typedef unsigned long long u64;
struct Item {
    int key; std::string name;
    friend auto operator<=>(const Item&, const Item&) = default;
};
struct Noted {
    int v; static inline int live = 0, copies = 0, moves = 0;
    Noted(int v = 0) : v(v) { ++live; }
    Noted(const Noted& o) : v(o.v) { ++live; ++copies; }
    Noted(Noted&& o) noexcept : v(o.v) { ++live; ++moves; o.v = -1; }
    Noted& operator=(const Noted& o) { v = o.v; ++copies; return *this; }
    Noted& operator=(Noted&& o) noexcept { v = o.v; ++moves; o.v = -1; return *this; }
    ~Noted() { --live; }
    friend bool operator<(const Noted& a, const Noted& b) { return a.v < b.v; }
    friend bool operator==(const Noted& a, const Noted& b) { return a.v == b.v; }
};
template <class T> struct Counting {
    using value_type = T; static inline int got = 0, given = 0; int tag = 0;
    Counting() = default; Counting(int t) : tag(t) {}
    template <class U> Counting(const Counting<U>& o) : tag(o.tag) {}
    T* allocate(std::size_t n) { got += (int)n; return std::allocator<T>{}.allocate(n); }
    void deallocate(T* p, std::size_t n) { given += (int)n; std::allocator<T>{}.deallocate(p, n); }
    template <class U> bool operator==(const Counting<U>& o) const { return tag == o.tag; }
};
struct Base { int x; template <class Self> auto&& get(this Self&& self) { return std::forward<Self>(self).x; } };
template <class... F> struct Over : F... { using F::operator()...; };
template <class R> void show(const char* what, R&& r) {
    printf("%s:", what);
    for (auto&& x : r) printf(" %lld", static_cast<long long>(x));
    printf("\\n");
}
struct Rand {
    using result_type = unsigned; unsigned s;
    static constexpr unsigned min() { return 0; } static constexpr unsigned max() { return 0xffffffffu; }
    unsigned operator()() { s ^= s << 13; s ^= s >> 17; s ^= s << 5; return s; }
};
"""

# (Each one word, so that "T(x)" is a conversion whatever T is.)
NUMBERS = ["int", "i64", "short", "u32", "long", "u8", "i8", "char", "u16"]


class Draw:
    def __init__(self, seed):
        self.r = random.Random(seed)

    def pick(self, *choices):
        return self.r.choice(choices)

    def num(self, low=1, high=20):
        return self.r.randint(low, high)

    def values(self, n=None, low=0, high=30):
        return ", ".join(str(self.r.randint(low, high)) for _ in range(n or self.r.randint(4, 9)))

    def number(self):
        return self.r.choice(NUMBERS)

    def test(self, x):
        return self.pick(f"{x} % {self.num(2, 5)} == {self.num(0, 1)}", f"{x} > {self.num()}", f"{x} < {self.num()}", f"{x} != {self.num()}")

    def change(self, x):
        return self.pick(f"{x} * {self.num(2, 5)}", f"{x} + {self.num()}", f"{self.num(30, 90)} - {x}", f"{x} * {x}", f"({x} << 1) ^ {self.num()}")


def vector_of(d, T, name="v"):
    return f"std::vector<{T}> {name}{{{d.values()}}};\n"


def sequences(d, T):
    C = d.pick("std::vector", "std::deque", "std::list", "std::forward_list")
    a = f"{C}<{T}, Counting<{T}>>" if d.num(0, 1) else f"{C}<{T}>"
    front = C in ("std::deque", "std::list", "std::forward_list")
    back = C != "std::forward_list"
    code = f"{a} c{{{d.values()}}};\n"
    if front:
        code += f"c.push_front({d.num()}); c.emplace_front({d.num()});\n"
    if back:
        code += f"c.push_back({d.num()}); c.emplace_back({d.num()});\n"
    code += f"std::erase_if(c, []({T} x) {{ return {d.test('x')}; }});\n"
    if C in ("std::list", "std::forward_list"):
        code += f"c.sort({d.pick('std::less<>{}', 'std::greater<>{}')}); c.unique(); {d.pick('c.reverse();', f'c.remove({d.num()});')}\n"
        code += f"{a} o{{{d.values()}}}; o.sort(); c.sort(); c.merge(o);\n"
    else:
        code += d.pick("rg::sort(c);", "rg::reverse(c);", "std::sort(c.begin(), c.end(), std::greater<>{});", f"c.resize({d.num()});")
        code += f"\nc.insert(c.begin(), {{{d.values(3)}}}); if (c.size() > 2) c.erase(c.begin() + 1);\n"
    code += f'show("seq", c); printf("%d\\n", (int)rg::distance(c));\n{a} k = c; {a} m = std::move(k); printf("%d\\n", (int)(m == c));\n'
    return code


def maps(d, T):
    order = d.pick("std::less<>", "std::greater<>", "ByLast", "ByLast")
    M = d.pick("std::map", "std::multimap")
    code = "struct ByLast { bool operator()(int a, int b) const { return a % 10 != b % 10 ? a % 10 < b % 10 : a < b; } };\n" if order == "ByLast" else ""
    code += f"{M}<int, {T}, {order}> m;\nfor (int i : {{{d.values()}}}) m.{d.pick('emplace(i, i * 3)', 'insert({i, i + 1})', 'emplace_hint(m.end(), i, 7)')};\n"
    if M == "std::map":
        code += f"m[{d.num()}] += {d.num()}; m.try_emplace({d.num()}, {d.num()}); m.insert_or_assign({d.num()}, {d.num()});\n"
    code += f"std::erase_if(m, [](auto& p) {{ return {d.test('p.first')}; }});\n"
    code += "if (auto n = m.extract(m.empty() ? 0 : m.begin()->first)) { n.key() += 100; m.insert(std::move(n)); }\n"
    code += f"if (auto it = m.lower_bound({d.num()}); it != m.end()) printf(\"lb %d\\n\", it->first);\n"
    code += 'for (auto& [k, v] : m) printf("%d=%lld,", k, (long long)v);\nprintf("\\n");\n'
    code += 'show("keys", m | rv::keys); show("values", m | rv::values);\n'
    return code


def sets(d, T):
    code = f"""struct Hash {{ std::size_t operator()(int x) const {{ return x % {d.num(2, 7)}; }} }};
struct Same {{ bool operator()(int a, int b) const {{ return a % {d.num(11, 17)} == b % {d.num(11, 17)}; }} }};
std::unordered_set<int, Hash> u{{{d.values()}}}; std::unordered_map<int, std::vector<{T}>, Hash> um;
for (int i : {{{d.values()}}}) {{ u.insert(i); um[i % {d.num(2, 6)}].push_back(i); }}
std::set<int> ordered(u.begin(), u.end()); show("set", ordered);
std::set<int> more{{{d.values()}}}; ordered.merge(more); show("merged", ordered); show("left", more);
long long sum = 0; for (auto& [k, v] : um) for (auto x : v) sum += (k + 1) * x;
printf("%lld %d %d %d\\n", sum, (int)um.size(), (int)u.count({d.num()}), (int)u.contains({d.num()}));
std::erase_if(um, [](auto& p) {{ return {d.test('p.first')}; }}); printf("%d\\n", (int)um.size());
"""
    return code


def queues(d, T):
    return f"""auto comp = []({T} a, {T} b) {{ return {d.pick('a > b', 'a < b', 'a % 7 < b % 7 || (a % 7 == b % 7 && a < b)')}; }};
std::priority_queue<{T}, std::vector<{T}>, decltype(comp)> q(comp);
for (int x : {{{d.values()}}}) q.push({T}(x));
while (!q.empty()) {{ printf("%d ", (int)q.top()); q.pop(); }}
std::stack<{T}> s; std::queue<{T}, std::list<{T}>> f;
for (int x : {{{d.values()}}}) {{ s.push({T}(x)); f.emplace({T}(x)); }}
while (!s.empty()) {{ printf("%d/%d ", (int)s.top(), (int)f.front()); s.pop(); f.pop(); }}
printf("\\n");
std::vector<{T}> h{{{d.values()}}}; rg::make_heap(h); h.push_back({d.num()}); rg::push_heap(h); rg::pop_heap(h); h.pop_back(); rg::sort_heap(h); show("heap", h);
"""


def view(d, T):
    return d.pick(
        f"rv::filter([]({T} x) {{ return {d.test('x')}; }})",
        f"rv::transform([]({T} x) {{ return {T}({d.change('x')}); }})",
        f"rv::take({d.num(1, 6)})", f"rv::drop({d.num(0, 3)})", "rv::reverse",
        f"rv::take_while([]({T} x) {{ return {d.test('x')}; }})",
        f"rv::drop_while([]({T} x) {{ return {d.test('x')}; }})",
        "rv::common")


def pipelines(d, T):
    code = vector_of(d, T)
    for i in range(d.num(1, 3)):
        # (A pipeline that begins with drop_while is kept in a variable: its begin() is not const.)
        source = d.pick("v", "rv::all(v)", f"rv::iota({T}(0), {T}({d.num(5, 20)}))", f"rv::repeat({d.num()}, 5)" if T == "int" else "v")
        stages = []
        # (reverse asks for a range that can go backwards and ends in an iterator.)
        backwards = not source.startswith("rv::repeat")
        for _ in range(d.num(1, 4)):
            stage = view(d, T)
            if stage == "rv::reverse" and not backwards:
                continue
            backwards = backwards and not stage.startswith(("rv::take", "rv::drop_while"))
            stages.append(stage)
        stages = stages or ["rv::common"]
        code += f"auto p{i} = {source} | " + " | ".join(stages) + f";\nshow(\"p{i}\", p{i});\n"
    return code


def splitting(d, T):
    words = d.pick("alpha,beta,,gamma,delta", "one two  three", "a-bb-ccc-dddd", "x")
    sep = d.pick(",", " ", "-", "b")
    return f"""std::string text = "{words}";
for (auto part : text | rv::split('{sep}')) printf("[%s]", std::string(part.begin(), part.end()).c_str());
printf("\\n");
std::vector<std::vector<{T}>> nested{{{{{d.values(2)}}}, {{}}, {{{d.values(3)}}}, {{{d.values(1)}}}}};
show("join", nested | rv::join);
auto sizes = nested | rv::transform([](const auto& n) {{ return n.size(); }}); show("sizes", sizes);
auto words = text | rv::split('{sep}') | rv::transform([](auto&& r) {{ return std::string_view(r.begin(), r.end()); }}) | rg::to<std::vector<std::string>>();
printf("%d %s\\n", (int)words.size(), (words | rv::join | rg::to<std::string>()).c_str());
std::string_view sv = text; sv.remove_prefix({d.num(0, 1)}); printf("%d %d %d\\n", (int)sv.find('{sep}'), (int)sv.rfind('a'), (int)sv.substr(0, 3).compare("alp"));
"""


def algorithms(d, T):
    field = d.pick("&Item::key", "&Item::name", "[](const Item& i) { return -i.key; }")
    names = ["ant", "bee", "cat", "dog", "eel", "fox", "gnu", "hen"]
    items = ", ".join(f'{{{d.num()}, "{d.r.choice(names)}"}}' for _ in range(d.num(4, 8)))
    return f"""std::vector<Item> items{{{items}}};
rg::{d.pick('sort', 'stable_sort')}(items, {d.pick('{}', 'std::greater{}')}, {field});
for (auto& i : items) printf("%d%s ", i.key, i.name.c_str());
printf("\\n");
auto big = rg::{d.pick('max', 'min')}(items, {{}}, {d.pick('&Item::key', '&Item::name')}); printf("%d%s\\n", big.key, big.name.c_str());
auto parted = rg::stable_partition(items, []({d.pick('int', 'auto')} k) {{ return {d.test('k')}; }}, &Item::key); printf("%d\\n", (int)(parted.begin() - items.begin()));
printf("%d %d %d\\n", (int)rg::count_if(items, []({T} k) {{ return {d.test('k')}; }}, &Item::key), (int)rg::any_of(items, [](const auto& n) {{ return n.size() > 2; }}, &Item::name),
       (int)(rg::find({'items'}, std::string("{d.r.choice(names)}"), &Item::name) - items.begin()));
{vector_of(d, T)}rg::sort(v); auto u = rg::unique(v); v.erase(u.begin(), u.end()); show("unique", v);
auto [lo, hi] = rg::equal_range(v, {T}({d.num()})); printf("%d %d %d\\n", (int)(lo - v.begin()), (int)(hi - v.begin()), (int)rg::binary_search(v, {T}({d.num()})));
rg::rotate(v, v.begin() + v.size() / 2); show("rotated", v);
auto [mn, mx] = rg::minmax_element(v); printf("%d %d\\n", (int)*mn, (int)*mx);
"""


def variants(d, T):
    return f"""using V = std::variant<int, std::string, Item, {'double' if d.num(0, 1) else 'long long'}>;
std::vector<V> all{{{d.num()}, std::string("s{d.num()}"), Item{{{d.num()}, "it"}}, V(std::in_place_index<3>, {d.num()}), {d.num()}}};
long long total = 0;
for (auto& v : all) total = total * 7 + std::visit(Over{{[](int i) -> long long {{ return {d.change('i')}; }}, [](const std::string& s) -> long long {{ return s.size(); }}, [](const Item& i) -> long long {{ return i.key; }}, [](auto x) -> long long {{ return (long long)x * 2; }}}}, v);
printf("%lld %d %d\\n", total, (int)all[{d.num(0, 4)}].index(), (int)std::holds_alternative<int>(all[{d.num(0, 4)}]));
printf("%d\\n", std::visit([](const auto& a, const auto& b) {{ return (int)(sizeof(a) == sizeof(b)) + 2 * (int)std::is_same_v<decltype(a), decltype(b)>; }}, all[{d.num(0, 4)}], all[{d.num(0, 4)}]));
V w = all[{d.num(0, 4)}]; w = "text"; w.emplace<int>({d.num()}); if (auto* p = std::get_if<int>(&w)) printf("%d\\n", *p);
try {{ (void)std::get<std::string>(w); }} catch (const std::bad_variant_access&) {{ printf("bad\\n"); }}
all[0].swap(all[1]); printf("%d %d %d\\n", (int)all[0].index(), (int)(all[0] == all[1]), (int)(all[{d.num(0, 2)}] < all[{d.num(3, 4)}]));
"""


def optionals(d, T):
    return f"""auto half = []({T} x) -> std::optional<{T}> {{ if ({d.test('x')}) return std::nullopt; return {T}(x / 2); }};
for ({T} x : {{{d.values()}}}) {{
    auto r = std::optional<{T}>(x).and_then(half){d.pick('.and_then(half)', '')}.transform([](auto y) {{ return static_cast<int>({d.change('y')}); }}).or_else([] {{ return std::optional<int>({d.num()}); }});
    printf("%d%c ", (int)r.value_or(-1), r ? 'y' : 'n');
}}
printf("\\n");
std::optional<Noted> n; n.emplace({d.num()}); auto m = n; m = std::move(n); n.reset(); printf("%d %d %d %d\\n", m->v, (int)n.has_value(), (int)(m < n), (int)(m == Noted({d.num()})));
"""


def expected(d, T):
    return f"""enum class Err {{ small, odd }};
auto check = []({T} x) -> std::expected<{T}, Err> {{ if ({d.test('x')}) return std::unexpected(Err::{d.pick('small', 'odd')}); return {T}({d.change('x')}); }};
for ({T} x : {{{d.values()}}}) {{
    auto r = check(x).and_then(check).transform([](auto y) {{ return std::to_string(y + 1); }}).transform_error([](Err e) {{ return (int)e + {d.num()}; }});
    if (r) printf("%s ", r->c_str()); else printf("e%d ", r.error());
    auto o = check(x).or_else([](Err e) -> std::expected<{T}, int> {{ return std::unexpected((int)e); }}); printf("%d ", (int)o.value_or({d.num()}));
}}
printf("\\n");
"""


def converting(d, T):
    base = d.pick(2, 8, 10, 16, 36)
    return f"""char buffer[80];
for (long long x : {{{d.values()}, -{d.num(1, 100000)}, {d.num(1, 100000)}}}) {{
    auto r = std::to_chars(buffer, buffer + sizeof buffer, ({T})x, {base});
    std::string s(buffer, r.ptr); {T} back = 0; auto f = std::from_chars(s.data(), s.data() + s.size(), back, {base});
    printf("%s:%d:%d ", s.c_str(), (int)back, (int)(f.ec == std::errc{{}}));
}}
printf("\\n");
for (std::string_view t : {{"123", "-77", "99999999999999999999", "", "12ab", "+5"}}) {{
    {T} v = {d.num()}; auto f = std::from_chars(t.data(), t.data() + t.size(), v);
    printf("%d,%d,%d ", (int)v, (int)f.ec, (int)(f.ptr - t.data()));
}}
printf("\\n");
"""


def times(d, T):
    return f"""using namespace std::chrono_literals;
std::chrono::duration<{d.pick('int', 'long long', 'long')}, std::ratio<{d.pick(1, 60, 7)}>> own({d.num(1, 5000)});
auto total = own + {d.num()}h + {d.num()}min - {d.num()}s + std::chrono::milliseconds({d.num(1, 100000)});
printf("%lld %lld %lld %lld\\n", (long long)std::chrono::duration_cast<std::chrono::seconds>(total).count(), (long long)std::chrono::floor<std::chrono::minutes>(total).count(),
       (long long)std::chrono::ceil<std::chrono::hours>(total).count(), (long long)std::chrono::round<std::chrono::seconds>(total).count());
std::chrono::year_month_day ymd{{std::chrono::year{{{d.num(1900, 2100)}}} / {d.num(1, 12)} / {d.num(1, 28)}}};
std::chrono::sys_days day = ymd; day += std::chrono::days{{{d.num(1, 5000)}}}; std::chrono::year_month_day next{{day}};
printf("%d %u %u %u %d %d\\n", (int)next.year(), (unsigned)next.month(), (unsigned)next.day(), std::chrono::weekday{{day}}.c_encoding(), (int)next.ok(), (int)(next > ymd));
std::chrono::hh_mm_ss hms{{std::chrono::seconds({d.num(1, 100000)})}}; printf("%d:%d:%d\\n", (int)hms.hours().count(), (int)hms.minutes().count(), (int)hms.seconds().count());
"""


def formatting(d, T):
    spec = d.pick("", ":5", ":<6", ":^7", ":>6", ":+d", ":#x", ":08b", ":#o", ":X", ":*^9")
    return f"""{T} x = {d.num(0, 100)};
std::string s = std::format("{{{spec}}}|{{}} {{:>4}} {{}} {{}}", x, "lit", std::string("str"), {d.pick('true', 'false')}, 'q');
printf("%s\\n", s.c_str());
std::string o; for (int i : {{{d.values()}}}) std::format_to(std::back_inserter(o), "{{1}}{{0}};", i, {d.num()});
printf("%s %d\\n", o.c_str(), (int)std::formatted_size("{{:{d.num(1, 9)}}}", x));
char small[6]; auto r = std::format_to_n(small, 5, "{{}}{{}}", {d.num(100, 100000)}, x); *r.out = 0; printf("%s %d\\n", small, (int)r.size);
printf("%s\\n", std::format("{{:{{}}}}|{{}}", x, {d.num(1, 8)}, {d.num()}).c_str());
"""


def tuples(d, T):
    return f"""auto t = std::make_tuple({T}({d.num()}), std::string("t{d.num()}"), u64({d.num()}), Item{{{d.num()}, "z"}});
auto [a, b, c, e] = t; auto& [ra, rb, rc, re] = t; ra += {d.num()}; rc *= 2;
printf("%d %s %lld %d %d %lld\\n", (int)a, b.c_str(), c, e.key, (int)std::get<0>(t), (long long)std::get<u64>(t));
auto u = std::tuple_cat(std::tie(a, b), std::make_pair({d.num()}, 'c'), std::tuple<>{{}});
printf("%d\\n", (int)std::apply([](auto&&... xs) {{ return (0 + ... + (int)sizeof(xs)); }}, u));
std::apply([](auto&&... xs) {{ ((printf("%d,", (int)std::is_lvalue_reference_v<decltype(xs)>)), ...); }}, {d.pick('u', 'std::move(u)', 'std::as_const(u)')});
printf("\\n");
std::pair p{{{d.num()}, std::string("p")}}, q = p; q.first += {d.num(0, 2)}; printf("%d %d %d\\n", (int)(p < q), (int)(p == q), (int)((p <=> q) < 0));
int x = {d.num()}, y = {d.num()}; std::tie(x, y) = std::make_pair(y, x + y); printf("%d %d %d\\n", x, y, (int)(std::tie(x, y) < std::make_tuple(y, x)));
struct Made {{ int a; std::string s; Made(int a, std::string s) : a(a), s(std::move(s)) {{}} }};
auto made = std::make_from_tuple<Made>(std::tuple({d.num()}, "made")); printf("%d %s\\n", made.a, made.s.c_str());
"""


def pointers(d, T):
    return f"""struct Node {{ std::string s; std::shared_ptr<Node> next; std::weak_ptr<Node> back; int n; Node(std::string s, int n) : s(std::move(s)), n(n) {{}} ~Node() {{ printf("~%s ", s.c_str()); }} }};
struct Del {{ int* count; void operator()(Noted* p) const {{ ++*count; delete p; }} }};
int deleted = 0;
{{
    std::vector<std::unique_ptr<Noted, Del>> owned;
    for (int i : {{{d.values()}}}) owned.emplace_back(new Noted(i), Del{{&deleted}});
    rg::sort(owned, {d.pick('{}', 'std::greater{}')}, [](auto& p) {{ return p->v; }});
    std::erase_if(owned, [](const auto& p) {{ return {d.test('p->v')}; }});
    auto taken = owned.empty() ? nullptr : std::move(owned.front());
    printf("%d %d %d ", (int)owned.size(), deleted, taken ? taken->v : -1);
    auto a = std::make_shared<Node>("a", {d.num()}); a->next = std::make_shared<Node>("b", {d.num()}); a->next->back = a;
    std::shared_ptr<int> alias(a, &a->next->n); std::weak_ptr<Node> w = a->next;
    printf("%ld %d ", a.use_count(), *alias);
    {{ auto locked = a->next->back.lock(); printf("%ld ", locked.use_count()); }}
    a.reset(); printf("%d %ld %d\\n", (int)w.expired(), alias.use_count(), *alias);
}}
printf("\\n%d %d\\n", deleted, Noted::live);
"""


def throwing(d, T):
    return f"""struct Bad : std::runtime_error {{ int code; Bad(int c) : std::runtime_error("bad " + std::to_string(c)), code(c) {{}} }};
struct Guard {{ int v; ~Guard() {{ printf("~g%d ", v); }} }};
struct Fragile {{ int v; Fragile(int v) : v(v) {{ if (v == {d.num(0, 30)} || v > {d.num(20, 40)}) throw Bad(v); }} Fragile(const Fragile& o) : v(o.v) {{}} ~Fragile() {{ printf("~%d ", v); }} }};
for (int round : {{{d.values(4)}}}) {{
    try {{
        Guard g{{round}};
        std::vector<Fragile> all; all.reserve({d.num(2, 12)});
        for (int i : {{round, {d.values()}}}) all.emplace_back(i);
        if ({d.test('round')}) throw std::out_of_range("range");
        if (round % 3 == 0) std::vector<int>(2).at(round + 5) = 1;
        printf("fine %d\\n", (int)all.size());
    }} catch (const Bad& b) {{ printf("| %s %d\\n", b.what(), b.code); }}
    catch (const {d.pick('std::logic_error', 'std::out_of_range', 'std::exception')}& e) {{ printf("| %s\\n", e.what()); }}
    catch (...) {{ printf("| other\\n"); }}
}}
std::function<void(int)> again = [&](int n) {{ Guard g{{n}}; if (n == 0) throw Bad({d.num()}); try {{ again(n - 1); }} catch (Bad& b) {{ b.code += n; if (n % 2) throw; throw Bad(b.code * 2); }} }};
try {{ again({d.num(1, 5)}); }} catch (const Bad& b) {{ printf("| %d %s\\n", b.code, b.what()); }}
"""


def callables(d, T):
    return f"""struct Acc {{ int total = 0; int add(int x) {{ return total += x; }} int get() const {{ return total; }} int twice(this const Acc& s) {{ return s.total * 2; }} }};
Acc acc;
std::function<int(int)> f = std::bind_front(&Acc::add, &acc);
f({d.num()}); f({d.num()});
auto get = std::mem_fn(&Acc::get); auto ref = std::ref(acc);
printf("%d %d %d %d %d\\n", get(acc), get(&acc), std::invoke(&Acc::total, ref), ref.get().twice(), std::invoke(&Acc::twice, acc));
auto minus = [](int a, int b) {{ return a - b; }};
auto one = std::bind_front(minus, {d.num()}); auto other = std::not_fn([](int x) {{ return {d.test('x')}; }});
printf("%d %d %d\\n", one({d.num()}), (int)other({d.num()}), std::invoke(std::plus<>{{}}, {d.num()}, {d.num()}));
std::vector<std::function<{T}({T})>> fs; int k = {d.num()};
fs.push_back([k]({T} x) {{ return {T}(x + k); }}); fs.push_back([&k]({T} x) {{ return {T}(x * k); }}); fs.push_back([s = std::string("abc")]({T} x) {{ return {T}(x + s.size()); }});
{T} v = {d.num()}; for (auto& g : fs) v = g(v); ++k; for (auto& g : fs | rv::reverse) v = g(v); printf("%d\\n", (int)v);
auto copy = fs; fs.clear(); printf("%d %d %d\\n", (int)copy.size(), (int)copy[{d.num(0, 2)}]({d.num()}), (int)(bool)std::function<void()>());
"""


def arrays(d, T):
    rows, cols = d.num(2, 5), d.num(2, 5)
    layout = d.pick("std::layout_right", "std::layout_left")
    return f"""std::array<{T}, {rows * cols}> raw{{}}; std::iota(raw.begin(), raw.end(), {T}({d.num()}));
std::mdspan<{T}, std::dextents<int, 2>, {layout}> grid(raw.data(), {rows}, {cols});
long long s = 0; for (int i = 0; i < grid.extent(0); ++i) for (int j = 0; j < grid.extent(1); ++j) s = s * 3 + grid[i, j];
printf("%lld %d %d\\n", s, (int)grid.size(), (int)grid.stride({d.num(0, 1)}));
std::mdspan<{T}, std::extents<int, {rows}, {cols}>> fixed(raw.data()); fixed[{d.num(0, rows - 1)}, {d.num(0, cols - 1)}] += {d.num()};
std::span<{T}> all(raw); show("span", all.subspan({d.num(0, 2)}, {d.num(1, 3)})); show("last", all.last({d.num(1, 4)})); show("first", std::span(raw).template first<{d.num(1, 4)}>());
auto a = std::to_array({{{d.values(5)}}}); std::array b{{{d.values(5)}}}; printf("%d %d\\n", (int)(a < b), (int)(a == b)); a.swap(b); show("a", a);
"""


def bits(d, T):
    U = d.pick("u32", "u64", "u8", "u16")
    n = d.pick(8, 13, 32, 65, 100)
    return f"""for ({U} x : {{{", ".join(f"{U}({v})" for v in d.values().split(", "))}, ({U})-{d.num()}}}) printf("%d%d%d%d%d ", std::popcount(x), std::countl_zero(x), std::countr_one(x), (int)std::bit_width(x), (int)std::has_single_bit(x));
printf("\\n");
for ({U} x : {{{", ".join(f"{U}({v})" for v in d.values().split(", "))}}}) printf("%llu,%llu,%llu ", (unsigned long long)std::rotl(x, {d.num(-9, 40)}), (unsigned long long)std::bit_floor(x), (unsigned long long)std::byteswap(x));
printf("\\n");
std::bitset<{n}> b({d.num(1, 100000)}ull), c(std::string("{''.join(d.pick('0', '1') for _ in range(7))}"));
b <<= {d.num(0, 9)}; b ^= c; b.set({d.num(0, n - 1)}).flip({d.num(0, n - 1)}); b[{d.num(0, n - 1)}] = !b[{d.num(0, n - 1)}];
printf("%d %d %d %s\\n", (int)b.count(), (int)b.any(), (int)(b == c), (b >> {d.num(0, 5)}).to_string().c_str());
float f = {d.num()}.5f; auto r = std::bit_cast<unsigned>(f); printf("%u\\n", r);
"""


def sums(d, T):
    return f"""{vector_of(d, T)}std::vector<long long> o(v.size());
std::partial_sum(v.begin(), v.end(), o.begin()); show("partial", o);
std::adjacent_difference(v.begin(), v.end(), o.begin()); show("adjacent", o);
std::exclusive_scan(v.begin(), v.end(), o.begin(), {d.num()}LL); show("exclusive", o);
std::inclusive_scan(v.begin(), v.end(), o.begin(), {d.pick('std::plus<>{}', 'std::multiplies<>{}', '[](auto a, auto b) { return a * 2 + b; }')}); show("inclusive", o);
printf("%lld %lld %lld\\n", (long long)std::accumulate(v.begin(), v.end(), {d.num()}LL), (long long)std::inner_product(v.begin(), v.end(), v.rbegin(), 0LL),
       (long long)std::transform_reduce(v.begin(), v.end(), {d.num()}LL, std::plus<>{{}}, []({T} x) {{ return (long long){d.change('x')}; }}));
printf("%d %d %d %d\\n", (int)std::gcd({d.num(1, 500)}, {d.num(1, 500)}), (int)std::lcm({d.num()}, {d.num()}), (int)std::midpoint({T}({d.num()}), {T}({d.num()})), (int)std::clamp({d.num()}, {d.num(1, 8)}, {d.num(9, 20)}));
printf("%lld\\n", (long long)rg::fold_left(v, {d.num()}LL, [](long long a, {T} b) {{ return a * {d.num(1, 5)} + b; }}));
Rand g{{{d.num(1, 100000)}u}}; rg::shuffle(v, g); show("shuffled", v); std::vector<{T}> some; std::sample(v.begin(), v.end(), std::back_inserter(some), {d.num(1, 4)}, g); printf("%d\\n", (int)some.size());
rg::sort(v); int count = 0; do ++count; while (rg::next_permutation(v).found && count < {d.num(5, 40)}); show("permuted", v);
"""


def generating(d, T):
    return f"""struct Gen {{
    struct promise_type {{
        {T} value;
        Gen get_return_object() {{ return Gen{{std::coroutine_handle<promise_type>::from_promise(*this)}}; }}
        std::suspend_always initial_suspend() {{ return {{}}; }} std::suspend_always final_suspend() noexcept {{ return {{}}; }}
        std::suspend_always yield_value({T} x) {{ value = x; return {{}}; }} void return_void() {{}} void unhandled_exception() {{ throw; }}
    }};
    std::coroutine_handle<promise_type> h;
    Gen(std::coroutine_handle<promise_type> h) : h(h) {{}} Gen(Gen&& o) : h(std::exchange(o.h, nullptr)) {{}} ~Gen() {{ if (h) h.destroy(); }}
    bool next() {{ h.resume(); return !h.done(); }}
}};
auto each = [](std::vector<{T}> v, int times) -> Gen {{ Noted n{{times}}; for (int i = 0; i < times; ++i) for (auto& x : v) if ({d.test('x')}) co_yield {T}({d.change('x')} + n.v); else co_yield x; }};
for (Gen g = each({{{d.values()}}}, {d.num(1, 3)}); g.next();) printf("%d ", (int)g.h.promise().value);
printf("\\n");
std::vector<Gen> many; for (int i = 0; i < 3; ++i) many.push_back(each({{{T}(i), {d.values(3)}}}, 2));
for (bool any = true; any;) {{ any = false; for (auto& g : many) if (!g.h.done() && g.next()) {{ printf("%d ", (int)g.h.promise().value); any = true; }} }}
printf("\\n%d\\n", Noted::live);
"""


def comparing(d, T):
    return f"""struct V {{ int a; std::string b; {T} c; auto operator<=>(const V&) const = default; }};
std::vector<V> v;
for (int i : {{{d.values()}}}) v.push_back({{i % {d.num(2, 5)}, std::string(i % 3 + 1, char('a' + i % {d.num(2, 5)})), {T}(i)}});
rg::sort(v{d.pick('', ', std::greater{}')});
for (auto& x : v) printf("%d%s%d ", x.a, x.b.c_str(), (int)x.c);
std::vector<int> p{{{d.values(3, 0, 3)}}}, q{{{d.values(3, 0, 3)}}};
auto o = std::lexicographical_compare_three_way(p.begin(), p.end(), q.begin(), q.end());
printf("\\n%d %d %d %d %d\\n", (int)(o < 0), (int)(o == 0), (int)(p < q), (int)std::is_gt(std::string("ab") <=> std::string("{d.pick('a', 'ab', 'b')}")), (int)std::cmp_less(-{d.num()}, {d.num()}u));
printf("%d %d %d\\n", (int)std::in_range<signed char>({d.num(0, 300)}), (int)rg::equal(p, q), (int)(std::compare_strong_order_fallback(p.empty() ? 0 : p[0], {d.num(0, 3)}) < 0));
"""


def anything(d, T):
    return f"""std::vector<std::any> v{{{d.num()}, std::string("any"), Item{{{d.num()}, "n"}}, {T}({d.num()}), {d.num()}LL}};
for (auto& a : v) {{
    if (auto* p = std::any_cast<int>(&a)) printf("i%d ", *p);
    else if (auto* s = std::any_cast<std::string>(&a)) printf("s%s ", s->c_str());
    else if (a.type() == typeid(Item)) printf("I%d ", std::any_cast<const Item&>(a).key);
    else if (auto* t = std::any_cast<{T}>(&a)) printf("t%d ", (int)*t);
    else printf("? ");
}}
printf("\\n"); {{ std::any a = Noted({d.num()}), b = a; b.emplace<Noted>({d.num()}); a.swap(b); printf("%d %d\\n", std::any_cast<Noted&>(a).v, Noted::live); }}
printf("%d\\n", Noted::live);
try {{ (void)std::any_cast<double>(v[0]); }} catch (const std::bad_any_cast&) {{ printf("bad\\n"); }}
"""


def noted(d, T):
    C = d.pick("std::vector<Noted>", "std::deque<Noted>", "std::list<Noted>")
    return f"""{{
    {C} c;
    for (int i : {{{d.values()}}}) c.{d.pick('emplace_back(i)', 'push_back(i)', 'push_back(Noted(i))', 'insert(c.begin(), i)')};
    Noted x({d.num()}); c.push_back(x); c.push_back(std::move(x));
    std::erase_if(c, [](const Noted& n) {{ return {d.test('n.v')}; }});
    {C} k = c; k.{d.pick('clear()', 'resize(k.size() / 2)', 'resize(2)', 'resize(12)')}; c = {d.pick('k', 'std::move(k)')};
    for (auto& n : c) printf("%d ", n.v);
    printf("| %d %d %d\\n", Noted::live, Noted::copies, Noted::moves);
}}
printf("%d\\n", Noted::live);
"""


def operators(d, T):
    return f"""auto less = [](auto const& x, auto const& y) {{ return x < y; }};
auto show_all = [](auto const& xs) {{ for (auto const& x : xs) printf("%d/%d ", (int)x.a, (int)x.b); printf("\\n"); }};
std::vector<own::K> v; for (int i : {{{d.values()}}}) v.push_back({{i % {d.num(2, 9)}, i}});
std::sort(v.begin(), v.end(), less); show_all(v);
std::vector<std::pair<int, own::K>> p; for (auto& k : v) p.emplace_back(k.a % {d.num(2, 4)}, k);
rg::sort(p, less); for (auto& [n, k] : p) printf("%d:%d ", n, k.a); printf("\\n");
printf("%d %d %d\\n", (int)(v.front() < v.back()), (int)(std::max(v.front(), v.back()).a), (int)(std::find(v.begin(), v.end(), v.back()) - v.begin()));
printf("%d %d\\n", (int)(std::make_optional(v[0]) == std::make_optional(v[1])), (int)(std::tuple(v[0], 1) < std::tuple(v[1], 2)));
"""


OPERATORS = """namespace own {
struct K { int a; int b; };
inline bool operator<(const K& x, const K& y) { return x.a != y.a ? x.a < y.a : x.b < y.b; }
inline bool operator==(const K& x, const K& y) { return x.a == y.a && x.b == y.b; }
}
"""


def iterators(d, T):
    return f"""struct Count {{
    using value_type = {T}; using difference_type = std::ptrdiff_t; int at = 0, step = 1;
    {T} operator*() const {{ return {T}(at); }}
    Count& operator++() {{ at += step; return *this; }} Count operator++(int) {{ auto old = *this; ++*this; return old; }}
    bool operator==(const Count&) const = default;
}};
struct Upto {{ int n; bool operator==(const Count& c) const {{ return c.at >= n; }} }};
static_assert(std::forward_iterator<Count>);
rg::subrange r{{Count{{{d.num()}, {d.num(1, 5)}}}, Upto{{{d.num(20, 60)}}}}};
show("r", r | rv::filter([](auto x) {{ return {d.test('x')}; }}) | rv::transform([](auto x) {{ return {d.change('x')}; }}));
printf("%d %d %d\\n", (int)rg::distance(r), (int)*rg::find_if(r, [](auto x) {{ return x > {d.num()}; }}), (int)rg::count(r, {T}({d.num()})));
std::vector<{T}> out; rg::copy(r, std::back_inserter(out)); rg::reverse(out); show("out", out);
{T} a[{d.num(3, 6)}] = {{{d.values(3)}}}; show("arr", a); printf("%d %d\\n", (int)std::size(a), (int)*std::rbegin(a));
"""


def constrained(d, T):
    return f"""auto kind = Over{{[](std::integral auto x) {{ return (int)sizeof(x); }}, [](std::floating_point auto) {{ return 100; }}, [](std::ranges::range auto const& r) {{ return 200 + (int)std::ranges::distance(r); }}}};
printf("%d %d %d %d\\n", kind({T}({d.num()})), kind(1.5), kind(std::string("abc")), kind(std::vector<{T}>{{{d.values()}}}));
Base b{{{d.num()}}}; b.get() += {d.num()}; const Base c = b; printf("%d %d %d\\n", b.get(), c.get(), (int)std::is_rvalue_reference_v<decltype(std::move(b).get())>);
auto fact = [](this auto&& self, int n) -> long long {{ return n < 2 ? 1 : n * self(n - 1); }}; printf("%lld\\n", fact({d.num(2, 12)}));
auto all = [](auto... xs) {{ return std::max({{(long long)xs...}}); }}; printf("%lld %d\\n", all({T}({d.num()}), {d.num()}, {d.num()}LL), (int)std::min({{{d.values()}}}));
std::common_type_t<{T}, long long> w = {d.num()}; printf("%d %d\\n", (int)sizeof(w), (int)std::convertible_to<{T}, std::string>);
"""


def uninitialized(d, T):
    return f"""alignas(Noted) unsigned char raw[sizeof(Noted) * 12]; Noted* p = reinterpret_cast<Noted*>(raw);
std::vector<Noted> from{{{d.values(4)}}};
std::uninitialized_copy(from.begin(), from.end(), p); std::uninitialized_move_n(from.begin(), 2, p + 4); std::construct_at(p + 6, {d.num()});
rg::uninitialized_fill_n(p + 7, 2, Noted({d.num()})); std::uninitialized_value_construct_n(p + 9, 2);
for (int i = 0; i < 11; ++i) printf("%d ", p[i].v); printf("| %d\\n", Noted::live);
std::destroy_n(p, 11); printf("%d\\n", Noted::live);
auto u = std::make_unique<{T}[]>({d.num(2, 9)}); u[1] = {d.num()}; auto w = std::make_unique_for_overwrite<int>(); *w = u[1]; printf("%d %d\\n", (int)u[0], *w);
Counting<Noted> a; using Tr = std::allocator_traits<Counting<Noted>>; Noted* q = Tr::allocate(a, 3); Tr::construct(a, q, {d.num()}); printf("%d\\n", q->v); Tr::destroy(a, q); Tr::deallocate(a, q, 3);
printf("%d %d %d\\n", std::exchange(from[0].v, {d.num()}), Counting<Noted>::got - Counting<Noted>::given, (int)std::addressof(from[0])->v);
"""


SECTIONS = [sequences, maps, sets, queues, pipelines, pipelines, splitting, algorithms, variants, optionals, expected, converting, times,
            formatting, tuples, pointers, throwing, callables, arrays, bits, sums, generating, comparing, anything, noted, operators, iterators, constrained, uninitialized]


def program(seed):
    d = Draw(seed)
    parts = []
    calls = []
    for i, section in enumerate(d.r.sample(SECTIONS, 4)):
        # (Half of them in a template of the program's own, where the types depend on its parameter.)
        if d.num(0, 1):
            body = section(d, "T")
            parts.append(f"template <class T, int N = {d.num()}> void s{i}() {{ // {section.__name__}\n{body}}}\n")
            calls.append(f"s{i}<{d.number()}>();")
        else:
            parts.append(f"static void s{i}() {{ // {section.__name__}\n{section(d, d.number())}}}\n")
            calls.append(f"s{i}();")
    return ("".join(f"#include <{h}>\n" for h in HEADERS) + PRELUDE + OPERATORS + "\n".join(parts) + "int main() {\n    "
            + "\n    ".join(c + f' printf("-- {n}\\n");' for n, c in enumerate(calls)) + "\n    return 0;\n}\n")
