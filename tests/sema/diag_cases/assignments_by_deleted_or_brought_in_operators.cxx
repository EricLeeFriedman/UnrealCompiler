// Assignments where the operator chosen is deleted, the class's own or one written so, none is, or two are, beside those a base brings in.
struct AP { int v; };
struct AP5 { template <class T> AP5& operator=(const T&); };
struct A1 : AP { A1(); A1(const A1&); A1(int); using AP::operator=; A1& operator=(A1) = delete; };
void assigns(A1& o, A1& x, const A1& cx) {
    o = x;  // error
    o = cx;  // error
    o = A1();  // error
    o = AP();
}
struct A2 : AP { A2(); A2(const A2&); A2(int); A2& operator=(A2) = delete; A2& operator=(int); };
void assigns(A2& o, A2& x, const A2& cx) {
    o = x;  // error
    o = 1;
    o = A2();  // error
}
struct A3 : AP { A3(); A3(const A3&); using AP::operator=; A3& operator=(A3&&); };
void assigns(A3& o, A3& x, const A3& cx) {
    o = x;  // error
    o = cx;  // error
    o = A3();
    o = AP();
}
struct A4 : AP5 { A4(); A4(const A4&); using AP5::operator=; };
void assigns(A4& o) {
    o = {};  // error
}
struct A5 : AP { A5(); A5(const A5&); A5(int); using AP::operator=; };
void assigns(A5& o) {
    o = {};  // error
}
struct A6 : AP { A6(); A6(const A6&); A6(int); using AP::operator=; A6& operator=(int); };
void assigns(A6& o) {
    o = {};
}
struct A7 { A7(); A7(const A7&); A7(int); A7& operator=(int); };
void assigns(A7& o) {
    o = {};
}
struct A8 : AP { A8(); A8(const A8&); using AP::operator=; A8& operator=(A8&); };
void assigns(A8& o) {
    o = {};
}
struct A9 : AP { A9(); A9(const A9&); using AP::operator=; A9& operator=(int); A9& operator=(A9&&); };
void assigns(A9& o) {
    o = {};
}
struct A10 : AP5 { A10(); A10(const A10&); A10(int); using AP5::operator=; A10& operator=(A10&); };
void assigns(A10& o) {
    o = {};
}

struct BP { int v; };
struct BP5 { template <class T> BP5& operator=(const T&); };
struct B4 : BP5, BP { B4()=default; B4(const B4&)=default; B4(int); using BP::operator=; B4& operator=(B4) = delete; B4& operator=(int); };
void assigns(B4& o, B4& x, const B4& cx) {
    o = x;  // error
    o = cx;  // error
    o = B4();  // error
}
struct B11 : BP { B11()=default; B11(const B11&)=default; B11(int); using BP::operator=; B11& operator=(B11) = delete; B11& operator=(B11&&) = default; };
void assigns(B11& o, B11& x, const B11& cx) {
    o = x;  // error
    o = cx;  // error
}
struct B27 : BP { B27()=default; B27(const B27&)=default; B27(int); using BP::operator=; B27& operator=(int); B27& operator=(B27&&) = default; };
void assigns(B27& o, B27& x, const B27& cx) {
    o = x;  // error
    o = cx;  // error
}
struct B52 : BP { B52()=default; B52(const B52&)=default; B52(int); using BP::operator=; B52& operator=(B52&); };
void assigns(B52& o, B52& x, const B52& cx) {
    o = cx;
    o = B52();
}
struct B62 : BP { B62()=default; B62(const B62&)=default; B62(int); B62& operator=(B62)=delete; B62& operator=(B62&&)=default; };
void assigns(B62& o) {
    o = {};  // error
}
struct B71 : BP { B71()=default; B71(const B71&)=default; B71(int); using BP::operator=; template <class T> B71& operator=(T&&); B71& operator=(B71&&) = default; };
void assigns(B71& o, B71& x, const B71& cx) {
    o = cx;  // error
    o = x;
}

struct CP5 { int y = 5; template <class T> CP5& operator=(const T&); };
struct CP { int v; };
struct C : CP5 { C(const C&)=default; using CP5::operator=; C& operator=(C&&) = default; };
void assigns(C& o, C& x, const C& cx) {
    o = x;  // error
    o = cx;  // error
}
struct C2 : CP { C2()=default; C2(const C2&)=default; C2& operator=(const CP&); C2& operator=(C2&&); };
void assigns(C2& o, C2& x, const C2& cx) {
    o = x;  // error
    o = cx;  // error
    o = {};  // error
}
struct C3 : CP { C3()=default; C3(const C3&)=default; C3& operator=(C3&); };
void assigns(C3& o, C3& x, const C3& cx) {
    o = {};  // error
    o = cx;  // error
    o = C3();  // error
}
struct C4 : CP5 { C4()=default; C4(const C4&)=default; using CP5::operator=; C4& operator=(C4&); };
void assigns(C4& o, C4& x, const C4& cx) {
    o = {};
    o = cx;
    o = C4();
}

struct D { D& operator+=(D) = delete; D& operator=(const D&) = delete; D& operator=(int) = delete; D operator-(D) = delete; D& operator++() = delete; void m() = delete;};
struct E { E& operator=(E) = delete; };
struct F { F& operator=(F&) = delete; };
D operator*(D, D) = delete;
void f(D& a, D& b, E& e, F& g) {
    a += b;  // error
    a = b;  // error
    a = 1;  // error
    a - b;  // error
    ++a;  // error
    a.m();  // error
    e = e;  // error
    g = g;  // error
    a * b;  // error
}
