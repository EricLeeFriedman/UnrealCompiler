template <class T> struct Up {
    T* p;
    Up();
    Up(Up&&);
    Up(const Up&) = delete;
    Up& operator=(const Up&) = delete;
};
struct C { C(); Up<int> u; };
struct No { No(); No(const No&) = delete; };
struct M { M(); M(M&&) = default; Up<int> u; };
struct Ag { C c; int n; };
struct K { C c; K(const C& x) : c(x) {} };  // error
C Global;
C Copy = Global;  // error
C ByReference(C& a) { return a; }  // error
C ByPointer(C* a) { return *a; }  // error
Up<int> Member(Up<int>& a) { return a; }  // error
void Capture(C& a) { auto l = [a] {}; }  // error
void Default(C& a) { auto l = [=] { (void)a; }; }  // error
void Local() { C q; auto m = [q] {}; }  // error
void Nested() { auto l = [=] { C q; auto m = [q] {}; }; }  // error
void Elements(C (&x)[3]) { for (auto c : x) {} }  // error
void Constant(C (&x)[3]) { for (const auto c : x) {} }  // error
void Written(C (&x)[3]) { for (C c : x) {} }  // error
void New(C& a) { delete new C(a); }  // error
void Aggregate(C& a) { Ag g{a, 1}; }  // error
void Array(C& a) { C k[1] = {a}; }  // error
void Throw(No& a) { throw a; }  // error
void Moved(M& a) { M b = a; }  // error
void Direct(M& a) { M b(a); }  // error
