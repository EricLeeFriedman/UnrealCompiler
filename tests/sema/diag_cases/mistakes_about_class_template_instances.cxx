// What an instance of a class template does not allow is an error as it is of any other class: a constructor that is deleted, a private
// member named with the class, "override" of nothing.
template <class T> struct NoDefault { NoDefault() = delete; NoDefault(int); };
template <class T> struct NoCopy { NoCopy(); NoCopy(const NoCopy&) = delete; };
template <class T> struct Holds { NoDefault<T> n; Holds() {} };           // error
template <class T> struct Derives : NoDefault<T> { Derives() {} };        // error
template <class T> struct Guarded { protected: Guarded(); };
template <class T> struct Allowed : Guarded<T> { Allowed() {} };
void a0() {
    NoDefault<int> a;                                                    // error
    NoCopy<int> b;
    NoCopy<int> c(b);                                                    // error
    Holds<int> d;
    Derives<int> e;
    Allowed<int> f;
}
NoCopy<int> a1() { NoCopy<int> r; return r; }                            // error
NoCopy<int> a2() { return NoCopy<int>(); }

template <bool B> class Flag {
    static constexpr bool value = B;
    static int call(int);
    using type = int;
    int member;
    friend int allowed();
public:
    static constexpr bool open = B;
    using type2 = type;
};
bool b0() { return Flag<true>::value; }                                  // error
int b1() { return Flag<true>::call(1); }                                 // error
auto b2 = &Flag<true>::member;                                           // error
Flag<true>::type b3;                                                     // error
int b4(Flag<false>::type);                                               // error
Flag<true>::type2 b5;
bool b6() { return Flag<true>::open; }
template <class T> bool b7() { return Flag<sizeof(T) == 4>::value; }     // error
template bool b7<int>();
int allowed() { Flag<true>::type x = Flag<true>::value; return x; }

struct Base { virtual void f(); virtual int g(int); };
struct Plain { void f(); };
template <class T> struct Over : T {
    void f() override;                                                   // error
    void h();
};
Over<Base> c0;
Over<Plain> c1;
template <class T> struct Known : Base {
    void f() override;
    int g(T) override;                                                   // error
    void h() override;                                                   // error
};
Known<int> c2;
Known<char*> c3;

template <class T> struct Nowhere<T*> {};                                // error
template <> struct Nowhere2<int> {};                                     // error
template <class T> struct NeverMade : Base {
    void nowhere(T) override;
    void nowhere2() override;                                            // error
};
