// "__builtin_offsetof" names a member, which is used where it must be accessible.
class C {
    int m;
    friend struct S;
};
struct S { static const int v; };
struct U { static const int v; };
const int S::v = __builtin_offsetof(C, m);
const int U::v = __builtin_offsetof(C, m); // error
void f() { int v = __builtin_offsetof(C, m); } // error
