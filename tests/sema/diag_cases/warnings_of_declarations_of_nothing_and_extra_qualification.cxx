// flags: -Wmicrosoft-extra-qualification -Wmissing-declarations
// "int;" and "typedef struct A {};" declare no name; "void C::f();" in C itself names the class for nothing.
typedef struct A { int a; };  // error
typedef struct { int b; } Named;
typedef int;                  // error
typedef enum { G };           // error
int;                          // error
struct B;
struct B { int b; };
enum E { e };
E;                            // error
enum class F : int;
static union { int u; };
template <class T> struct Held;
template <class T> struct Held { T t; };
template struct Held<int>;
extern template struct Held<char>;
template <> struct Held<long>;
;
struct C {
    void C::f();                                  // error
    int C::g() { return 0; }                      // error
    static int C::h;                              // error
    template <class T> void C::each(T);           // error
    C::C(int);                                    // error
    C::~C();                                      // error
    C& C::operator=(const C&);                    // error
    union { int x; float y; };
    struct Inner { void f(); };
    void Inner_user(Inner);
    friend struct B;
    struct Later;
    int;                                          // error
    typedef Inner Again;
};
struct D : C {
    friend void C::f();
    using C::g;
    C::Inner member;
};
namespace N {
struct M { void f(); };
void M::f() {}
}
template <class T> struct Own {
    void Own::f();                                // error
    Own<T>* next;
    void g();
};
template <class T> void Own<T>::g() {}
void in_body() {
    int;                                          // error
    struct Local { int l; };
}
