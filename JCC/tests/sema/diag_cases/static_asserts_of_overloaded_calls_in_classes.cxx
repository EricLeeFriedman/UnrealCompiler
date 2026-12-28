// A static_assert among a class's members, an enumerator's value and a bit-field's width that call a function of several, of which
// the values alone do not tell the one chosen.
enum class ER { A = 1, B = 2, C = 4 };
constexpr ER operator|(ER a, ER b) { return ER(int(a) | int(b)); }
constexpr ER operator&(ER a, ER b) { return ER(int(a) & int(b)); }
constexpr bool operator!(ER a) { return int(a) == 0; }
struct FB {
    template <class T> static constexpr bool Ok(T) { return true; }
    static constexpr bool Ok(ER e) { return !(e & ER::C); }
    static constexpr int Num(double) { return 1; }
    static constexpr int Num(long long, int = 0) { return 2; }
    static constexpr int Ptr(const void*) { return 1; }
    static constexpr int Ptr(ER) { return 2; }
};
struct User {
    static_assert(FB::Ok(ER::C));  // error
    static_assert(FB::Ok(ER::A));
    static_assert(FB::Ok(1));
    static_assert(FB::Num(1.0f) == 2);  // error
    static_assert(FB::Num(1.0f) == 1);
    static_assert(FB::Ptr(nullptr) == 2);  // error
    static_assert(FB::Ptr(nullptr) == 1);
    static_assert(FB::Ptr(ER::A) == 1);  // error
    enum { E = FB::Ok(ER::C) ? 1 : 2 };
    static_assert(E == 1);  // error
    static_assert(E == 2);
    int bits : FB::Ok(ER::C) ? 3 : 4;
    struct Inner {
        static_assert(FB::Ok(ER::B | ER::C));  // error
        static_assert(!FB::Ok(ER::B | ER::C));
    };
};
template <class T> struct Of {
    static_assert(!FB::Ok(T::C));
    static_assert(FB::Ok(T::C));  // error
};
template struct Of<ER>;
void f() {
    struct L {
        static_assert(FB::Ok(ER::C));  // error
        static_assert(!FB::Ok(ER::C));
    };
    static_assert(FB::Ok(ER::C));  // error
}
static_assert(FB::Ok(ER::C));  // error
