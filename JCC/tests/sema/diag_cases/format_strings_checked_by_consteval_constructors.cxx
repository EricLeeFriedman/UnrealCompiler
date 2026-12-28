// A parameter made by a consteval constructor, as std::format's string is: evaluated at each call, in templates' instances too.
struct Str {
    const char* p;
    unsigned n;
    template <unsigned N>
    constexpr Str(const char (&s)[N]) : p(s), n(N - 1) {}
};
struct Fmt {
    Str s;
    template <unsigned N>
    consteval Fmt(const char (&t)[N]) : s(t) {
        int c = 0;
        for (unsigned i = 0; i < s.n; ++i)
            if (s.p[i] == '{') ++c;
        if (c != 1) throw "bad";
    }
};
template <class... A>
void print(Fmt f, A&&... a);
template <class... A>
void print2(const Fmt& f, A&&... a);
template <class... A>
struct FmtFor {
    template <unsigned N>
    consteval FmtFor(const char (&t)[N]) {
        unsigned c = 0;
        for (unsigned i = 0; i < N; ++i)
            if (t[i] == '{') ++c;
        if (c != sizeof...(A)) throw "bad";
    }
};
template <class T>
struct Id {
    using type = T;
};
template <class... A>
void print3(FmtFor<typename Id<A>::type...> f, A&&... a);
void h(int q) {
    print("{}", 1);
    print("{} {}", 1);  // error
    print2("{}", q);
    print2("", q);  // error
    print3("{}{}", 1, q);
    print3("{}", 1, q);  // error
    print3("{}{}", 1);  // error
    Fmt a("{}");
    Fmt b("{}{}");  // error
    Fmt c = "";  // error
}
template <class T>
void ht(T t) {
    print3("{}{}", 1, t);
    print3("{}", 1, t);
}
template <class T>
void hu(T t) {
    print3("{}", 1, t);  // error
}
template void hu<int>(int);
template <int N>
void hv() {
    print3("{}", 1, N);  // error
}
template void hv<3>();
