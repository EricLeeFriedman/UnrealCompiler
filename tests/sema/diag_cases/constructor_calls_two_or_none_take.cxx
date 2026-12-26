// Objects made by constructors of which two are equally good, or that none takes: variables, casts, "new", members, arguments and
// returned values. A class template's arguments are deduced first.
struct Base { int q; };
struct Converts {
    operator const char*() const { return nullptr; }
    operator int*() { return nullptr; }
};
struct TakesBase { TakesBase(Base&, int) {} TakesBase(Base&, Converts) {} };
struct Takes { Takes(Base*) {} };
struct ByInt { ByInt(int) {} };
struct Twice { Twice(const ByInt&) {} };
struct Two { Two(int*) {} Two(const char*) {} };
struct Numbers { Numbers(long) {} Numbers(double) {} };
template <class T, class U> struct Pair {};
template <class T, class U = char>
struct Deduced { Deduced(Pair<T, U>*&&) {} Deduced(const T*&) {} Deduced(U) {} };
Deduced(char) -> Deduced<char, long>;
template <class T> struct Instance { Instance(T*) {} Instance(const char*) {} };

void take(Two);
void take_const(const Two&);

void none(Converts c, int* p) {
    (void)new TakesBase(c, p);  // error
    TakesBase a(c, 1);  // error
    Takes b(c);  // error
    Takes d{c};  // error
    Takes e = p;  // error
    Twice f = 0L;  // error
    Twice g(0L);
}

void two(int n) {
    Two a(0);  // error
    Two b{0};  // error
    Two c = {0};  // error
    Two d = 0;  // error
    (void)Two(0);  // error
    (void)Two{0};  // error
    (void)(Two)0;  // error
    (void)static_cast<Two>(0);  // error
    (void)new Two(0);  // error
    (void)new Two{0};  // error
    Two&& e = 0;  // error
    Two f[1] = {0};  // error
    take(0);  // error
    take_const(0);  // error
    take({0});  // error
    a = 0;  // error
    Numbers g = n;  // error
    Numbers h(n);  // error
    Instance<int> i(nullptr);  // error
    Two j(&n);
    Two k("a");
    Numbers l = 1.0;
    Instance<int> m(&n);
}

void deduced() {
    const char zero = 0;
    const char one = 1;
    Deduced a(zero);  // error
    Deduced b{zero};  // error
    Deduced c(one);
}

Two returned() { return 0; }  // error
Two returned_list() { return {0}; }  // error

struct Holds {
    Two a;
    Two b = 0;  // error
    Holds() : a(0) {}  // error
    Holds(int) : a{0} {}  // error
    Holds(int* p) : a(p) {}
};
struct Derives : Two { Derives() : Two(0) {} };  // error

Two outside(0);  // error
Two outside_list{0};  // error
Two outside_copy = 0;  // error

// Given in braces to a parameter: "X(...)" takes any of them, where the constructor from a list takes none.
namespace std {
template <class E>
class initializer_list {
    const E* first;
    const E* last;
};
}  // namespace std
enum Kind { kKind };
struct Plain { int t; };
struct OfList {
    explicit OfList(std::initializer_list<int>) {}
    OfList(...) {}
};
struct OnlyList {
    OnlyList(std::initializer_list<int>) {}
};
void take_list(OfList);
void take_only_list(OnlyList);
void in_braces(Plain p, Kind k) {
    take_list({p, k});
    take_list({p, p});
    take_only_list({p, p});  // error
}
