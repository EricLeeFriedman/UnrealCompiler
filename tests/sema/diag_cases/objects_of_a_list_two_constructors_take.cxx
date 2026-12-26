// Objects made from one list in braces, which two constructors take as well.
struct Y{Y();Y(int);int a;}; struct Ag{int a;int b;}; struct Z{Z();Z(const Y&);Z(double);};
template <class T>struct Bx{T t;Bx();Bx(T);template <class U>Bx(const Bx<U>&);};
void f(Ag); void f(const Y&);
void f1() {
    f({1});  // error
}
struct A1 { A1(Ag); A1(const Y&); };
void f2() {
    A1 a({1});  // error
    A1 b{{1}};  // error
    A1 c = {{1}};  // error
    (void)A1({1});  // error
    (void)new A1({1});  // error
}
void h(A1);
void f3() {
    h({1});
    h({{1}});  // error
}
struct A2 { A2(const Bx<long>&); };
void f4() {
    A2 a({1});  // error
    A2 b({1l});  // error
    A2 c{{1}};
}
struct A3 { A3(Y); };
void f5() {
    A3 a({1});  // error
    A3 c{{1}};
    A3 d({});
}
struct A4 { A4(Y); A4(const A4&) = delete; };
void f6() {
    A4 a({1});  // error
    A4 d({});
}
struct A5 { A5(Y); A5(Z); };
void f7() {
    A5 a({1});  // error
    A5 b({1.5});  // error
    A5 d({});  // error
}
struct A6 { A6(int); A6(Y); };
void f8() {
    A6 a({1});
    A6 b({});
    A6 c({Y()});
}
struct A7 { A7(Y*); A7(Ag); };
void f9(Y* y) {
    A7 a({1});
    A7 b({});
    A7 c({y});
    A7 d({0});
}
