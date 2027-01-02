// flags: -Wsign-conversion -Wshorten-64-to-32
struct V { unsigned* begin() const; unsigned* end() const; };
struct L { long long* begin() const; long long* end() const; };
struct C { unsigned short* begin() const; unsigned short* end() const; };
void f(V v, L l, C c) {
    for (int x : v) {} // error
    for (int x : l) {} // error
    for (int x : c) {}
    for (unsigned x : c) {}
    for (short x : c) {} // error
    for (auto x : v) {}
    for (unsigned x : v) {}
}
