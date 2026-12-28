// The static_asserts of a class template's instance are to hold where what the code does with the class needs it whole: not only
// where an object of it is made.
template <class T> struct Sized { static_assert(sizeof(T) == 9); };      // error
template <class T> struct Asked { static_assert(sizeof(T) == 9); };      // error
template <class T> struct Constant { static_assert(sizeof(T) == 9); static constexpr int k = 3; };  // error
template <class T> struct Listed { static_assert(sizeof(T) == 9); enum { E = 4 }; };                // error
template <class T> struct Typed { static_assert(sizeof(T) == 9); using type = int; };               // error
template <class T> struct Static { static_assert(sizeof(T) == 9); static int st; };                 // error
template <class T> struct Called { static_assert(sizeof(T) == 9); static int f(); };                // error
template <class T> struct Pointed { static_assert(sizeof(T) == 9); int m; };                        // error
template <class T> struct Stepped { static_assert(sizeof(T) == 9); int m; };                        // error
template <class T> struct Indexed { static_assert(sizeof(T) == 9); int m; };                        // error
template <class T> struct Base { static_assert(sizeof(T) == 9); };       // error
template <class T> struct Derived : Base<T> { static constexpr int k = 3; };
int f1() { return sizeof(Sized<int>); }
static_assert(sizeof(Asked<int>) > 0);
int f2() { return Constant<int>::k; }
int f3() { return Listed<int>::E; }
Typed<int>::type f4;
int f5() { return Static<int>::st; }
int f6() { return Called<int>::f(); }
int f7(Pointed<int>* p) { return p->m; }
Stepped<int>* f8;
auto f9 = f8 + 1;
struct S {
    Indexed<int>* x;
    int q() { return x[1].m; }
};
int fa() { return Derived<int>::k; }

// Instantiated explicitly, with the classes in it.
template <class T> struct Made { static_assert(sizeof(T) == 9); };       // error
template <class T> struct Outer {
    struct Inner {
        static_assert(sizeof(T) == 9);  // error
    };
};
template struct Made<int>;
template struct Outer<int>;

// Only named, or only pointed to: not instantiated.
template <class T> struct Never { static_assert(sizeof(T) == 9); int m; };
template <class T> struct Holds { using type = T*; };
Never<int>* g1;
Holds<Never<int>>::type g2;
Never<int>& g3(Never<int>*);
void g4(Never<int>);
Never<int> g5();
using G6 = Never<int>;
int g7() { return sizeof(Never<int>*); }
template <class T> int g8() { return sizeof(Never<T>); }

// Nor where a function template is weighed whose arguments did not fit before the class is reached.
template <bool, class T = void> struct EnableIf {};
template <class T> struct EnableIf<true, T> { using type = T; };
struct True { static constexpr bool value = true; };
struct False { static constexpr bool value = false; };
template <class...> using ToTrue = True;
template <class... P> ToTrue<typename EnableIf<P::value>::type...> all(int);
template <class...> False all(...);
template <class... P> using All = decltype(all<P...>(0));
static_assert(!All<False, Never<int>>::value);
