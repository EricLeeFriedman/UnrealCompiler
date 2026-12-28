// "return;" where a value is returned, a value of type void as an operand, "->*" on what is no pointer, and initializers in class
// templates that no argument can make right.
template <class T> int a0(T) { if constexpr (sizeof(T) == 4) return; else return 1; }  // error
template <class T> int a1(T) { if constexpr (sizeof(T) == 4) return 1; else return; } // error
template <class T> auto a2(T t) {
    if (t) return;
    return 8;                                                            // error
}
template <class T> struct A { operator bool() { return; } };             // error
auto a3 = [](int) -> int { return; };                                    // error
auto a4 = [](int) -> void { return; };
template <class T> int a5(T) { if constexpr (sizeof(T) == 1) { return "x"; } else if constexpr (sizeof(T) == 4) { return "x"; } return 1; }  // error
void u0() { a0(1); a1(1); a2(1); A<int> a; (bool)a; a3(1); a5(1); }

template <class T> void nothing(T);
void plain();
int b0() { return nothing(1) + 1; }                                      // error
int b1() { return 3 * plain(); }                                         // error
int b2() { return sizeof(nothing(1)); }                                  // error
template <class F> int b3(F f) { return f(1) * 100; }                    // error
int b4() { return b3([](int) {}) + b3([](int a) { return a; }); }
int b5() { return (plain(), 1); }

struct M { int v; };
struct Conv { operator M*() const; };
int c0(M m, int M::*p) { return m->*p; }                                 // error
int c1(M* m, int M::*p) { return m->*p; }
int c2(Conv m, int M::*p) { return m->*p; }
template <class T> int c3(T m, int M::*p) { return m->*p; }              // error
int c4() { return c3(M{}, &M::v) + c3((M*)nullptr, &M::v); }

template <class T> struct D {
    static constexpr int v = "text";                                     // error
    int k = "text";                                                      // error
    int fine = 'a';
    const char* also = "text";
    T unknown = "text";
};

struct Fixed { Fixed(); Fixed(const Fixed&) = delete; };
struct Copied { Copied(); Copied(const Copied&); };
struct Moved { Moved(); Moved(Moved&&); };
struct Inside { Fixed f; };
Fixed e0() { Fixed r; return r; }                                        // error
Copied e1() { Copied r; return r; }
Moved e2() { Moved r; return r; }
Inside e3() { Inside r; return r; }                                      // error
Fixed e4(Fixed a) { return a; }                                          // error
Moved e5(Moved a) { return a; }
void e6() { Fixed r; Fixed s = static_cast<Fixed&&>(r); }                // error
