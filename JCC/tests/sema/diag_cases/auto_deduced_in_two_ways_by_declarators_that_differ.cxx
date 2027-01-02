// "auto" stands for one type in all the declarators of a declaration, whatever is around it in each, and in what a template makes.
void f1() { double d = 1; const auto &p = d, q = 1; } // error
void f2() { int a[2]; auto p = a, *q = a; } // error
void f3() { const int c = 1; auto &p = c, q = 1; } // error
template <class T> void f4(T a) { auto p = a, q = 1; } // error
template <class T> void f5(T a) { auto *p = &a, q = 1; } // error
template <class T> void f6(T a) { auto p = &a, *q = &a; } // error
template <class T> void f7(T a) { for (auto p = a, q = 1; p < q;) {} } // error
template <class T> struct F8 { void f(T a) { auto p = a, q = 1; } }; // error
void f9() { auto l = [](auto a) { auto p = a, q = 1; }; l(2.5); } // error
void uses() { f4(1.5); f5(1.5); f6(1.5); f7(1.5); F8<double>().f(1); }

// Right.
template <class T> void g1(T a) { auto p = a, q = 1; }
template <class T> void g2(T a) { const auto *p = &a, q = a, &r = a; auto *u = &a, v = a; }
template <class T> void g3(T* a, T* b) { for (auto i = a, e = b; i != e; ++i) {} auto i = a, *j = &i; }
template <class T> void g4(T a) { static auto p = a, q = a; }
template <class T> void g5(T a) { auto p = a, q = 1; }
void valid() {
    int c = 1;
    g1(1); g2(2.5); g2(1); g3(&c, &c + 1); g4(1);
    auto p = &c, *q = &p;
    const auto *r = &c, s = 1;
    auto *t = &c, u = 1, &v = c;
    auto &&w = c, &&x = c;
    const int k = 1;
    const auto &y = k, z = 2;
}
