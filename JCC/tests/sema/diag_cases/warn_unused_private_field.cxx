// flags: -Werror -Wunused-private-field
// Private fields nothing names, and neighbours that are kept.
struct S { S(); ~S(); };
struct P { int q; };
class C1 { int m1; public: C1() : m1(0) {} }; // error
class C2 { int m2 = 0; }; // error
class C3 { int* m3; public: C3(); };
class C4 { int m4; friend void use(int); };
class C5 { S m5; };
class C6 { P m6; };
class C7 { int m7[4]; }; // error
class C8 { int m8; void f(); };
class C9 { int m9; public: int g() const { return m9; } };
class C10 { int m10; public: C10(int v) : m10(v) {} }; // error
class C11 { int m11; void f(); }; void C11::f() {} // error
class C12 { [[maybe_unused]] int m12; };
class C13 { int m13; public: C13(); }; C13::C13() : m13(1) {} // error
class C14 { int m14; public: C14() { m14 = 1; } };
class C15 { int m15; struct In { int g(C15& c) { return c.m15; } }; };
class C16 { int m16; template<class T> void t() {} };
class C17 { int m17; public: C17() = default; C17(const C17&) = delete; };
class C18 { int m18; char x18; public: C18() : m18{1}, x18('a') {} }; // error
class C19 { int m19; public: C19(int (*f)()) : m19(f()) {} };
struct S20 { private: int m20; }; // error
union U { private: int m21; int m22; };
