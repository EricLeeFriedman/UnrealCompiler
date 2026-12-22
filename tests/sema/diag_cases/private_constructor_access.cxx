// A variable made by a constructor that is private, from outside its class, is an error; inside it, or where
// the class names a friend, it is not.
struct A { A(int); private: A(char*); };
struct B { private: B(); B(int); public: static B make(); };
struct C { private: C(); public: C(int); friend struct F; };
struct D { D() {} private: D(const D&); public: D(int); };
void f() {
    A a1(1);
    A a2((char*)0);   // error
    B b;              // error
    B b2(2);          // error
    C c(1);
    D d(3);
    D e(d);           // error
}
struct G { static void m(); private: G(); };
void G::m() { G g; }
