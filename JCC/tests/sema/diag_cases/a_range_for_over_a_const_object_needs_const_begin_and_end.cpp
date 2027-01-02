// A range-based for calls "begin" and "end" on the range as it is: a const one needs const ones.
struct S { int d[2]; int* begin() { return d; } int* end() { return d + 2; } };
struct T { int d[2]; int* begin() { return d; } int* end() { return d + 2; } const int* begin() const { return d; } };
struct U { const int* begin() const; const int* end() const; };
void a(const S& s, S& m) {
    for (int x : m) {}
    for (int x : s) {} // error
}
void b(const T& s) {
    for (int x : s) {} // error
}
void c(const U& s, U m) {
    for (int x : s) {}
    for (int x : m) {}
}
struct W { S s; void g() const { for (auto& x : s) {} } }; // error
template <class V> void g(const V& t) {
    for (auto x : t) {} // error
}
void f() { g(S{}); g(U{}); }
