struct FI{FI(int);}; struct A{int a; char b;}; extern int gi; extern double gd; extern long long gl; enum E{e1};
void i(int); void c(char); void f(float); void u(unsigned); void fi(FI); void a(A); void b(bool); void ri(const int&);
struct M{ M(int); void m(char); static void s(char); void operator()(char); }; template<class T> void t(T, char); void d(char, int=0);
void ov(int); void ov(const char*);
void t1() { i({1.5}); }  // error
void t2() { i({gd}); }  // error
void t4() { c({1}); }
void t5() { c({300}); }  // error
void t6() { u({-1}); }  // error
void t10() { a({1, gi}); }  // error
void t12() { ri({1.5}); }  // error
void t13(M& m) { m.m({gi}); }  // error
void t14(M& m) { M::s({gi}); }  // error
void t15(M& m) { m({gi}); }  // error
void t18() { M m({1.5}); }  // error
void t22() { const int k = 5; c({k}); M n({k}); }
void t23() { d({gi}); }  // error
void ok() { i({}); i({1}); a({}); a({1}); a({1, 'b'}); f({1}); f({0.5}); b({true}); ri({gi}); ri({2}); d({1}); d({'x'}, 2); u({1}); fi({2}); }

// What a conversion function gives is judged for a parameter by value, not for a reference's temporary.
struct GivesInt { operator int() const; };
struct ByReference { ByReference(short&&); ByReference(const float&, int); };
struct ByValue { ByValue(short); };
void converted(GivesInt g) {
    ByReference a{g};
    ByReference b{g, g};
    ByValue c{g};  // error
}
void chosen_at_run_time() { f({gi > 0 ? 1 : 2}); }  // error
