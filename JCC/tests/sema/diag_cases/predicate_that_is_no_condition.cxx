// In a template instance, a predicate that gives nothing, or no truth value, is no condition.
struct S {};
struct B { explicit operator bool() const; };
template <class F> void a(F f) { if (f()) {} } // error
template <class F> void b(F f) { if (!f()) {} } // error
template <class F> void c(F f) { while (f()) {} } // error
template <class F> void d(F f) { if (f()) {} if (!f()) {} while (f()) {} }
void t() {
    a([] {});
    b([] {});
    c([] { return S{}; });
    d([] { return B{}; });
    d([] { return 1; });
}
template <class F> void e(F f) { bool x = !f(); } // error
void u() { e([] {}); }
