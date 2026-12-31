// Everyday mistakes: a type where a value is wanted, a name declared only elsewhere, and a by-value range bound to "T&".
struct T { static int n; };
enum class E { a };
using U = int;
void g(int, int);
void take(T);
void f(int x, int* p, E e) {
    g(T, 1);  // error
    g(E, 1);  // error
    g(U, 1);  // error
    int y = T;  // error
    p = T;  // error
    take(T{});
    take(T());
    g(T::n, static_cast<int>(e));
    g(int(x), U(x));
    g(sizeof(T), alignof(E));
    g(__is_class(T), __is_enum(E));
    decltype(T::n) z = x;
    g(z, y);
}
int r() {
    return T;  // error
}
struct stat { int size; };
int stat(const char*, struct stat*);
int q(const char* path) {
    struct stat stat_buffer = {};
    return stat(path, &stat_buffer);
}
enum class Kind { T2, U };
struct T2 {};
void k() {
    g(T2, 1);  // error
}
void m() { int Entry = 0; static_cast<void>(Entry); }
void n() {
    Entry::Div(1);  // error
}
int Ch;
void c() {
    int x = Ch::Frag;  // error
    static_cast<void>(x);
}
struct Outer { struct Nested { static int Div(int); }; void f() { Nested::Div(1); } };
struct A {
    int count;
};
void h() {
    A a = {};
    a.count = 1;
    count = 2;  // error
}
struct It {
    int i;
    int operator*() const;
    It& operator++();
    bool operator!=(const It&) const;
};
struct W {
    It begin() const;
    It end() const;
};
void w(W range) {
    for (int& v : range) {}  // error
    for (auto& v : range) {}  // error
    for (const int& v : range) {}
    for (int&& v : range) {}
    for (auto v : range) {}
}

struct BitRef {
    bool& bit;
    operator bool&() { return bit; }
};
struct BitAt {
    bool* at;
    BitRef operator*() { return {*at}; }
    bool operator!=(BitAt o) { return at != o.at; }
    void operator++() { ++at; }
};
struct Bits {
    bool all[2];
    BitAt begin() { return {all}; }
    BitAt end() { return {all + 2}; }
};
void set_all(Bits& bits) {
    for (bool& b : bits) b = true;  // (by the conversion to "bool&")
    for (auto& b : bits) b.bit = true;  // error
}
