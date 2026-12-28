// "&C::m<int>" where another template of the name has more to deduce: the cast says which is meant.
struct C0 {
    template <class R, class T>
    R m(T);
    template <class T>
    static int m(const T&);
    template <class T>
    int k(T);
    template <class T>
    static int k(const T&, int);
};
auto a = static_cast<int (C0::*)(int*)>(&C0::m<int>);
int (C0::*b)(int*) = &C0::m<int>;
int (*c)(const int&) = &C0::m<int>;
auto d = static_cast<int (*)(const int&)>(&C0::m<int>);
auto e = static_cast<int (C0::*)(int)>(&C0::k<int>);
auto f = (int(C0::*)(int*)) & C0::m<int>;
struct D0 {
    template <class R, class T>
    R m(T);
    template <class T>
    static int m(const T&);
};
struct D1 {
    template <class R, class T>
    R m(T);
    template <class T>
    int m(const T&);
};
struct D2 {
    template <class R, class T>
    R m(T);
    int m(int);
};
struct D3 {
    template <class R, class T>
    R m(T);
};
struct D4 {
    template <class T>
    static int m(T);
    template <class R, class T>
    R m(T);
};
auto h0 = static_cast<int (D0::*)(int*)>(&D0::m<int>);
auto h1 = static_cast<int (D1::*)(int*)>(&D1::m<int>);
auto h2 = static_cast<int (D2::*)(int*)>(&D2::m<int>);
auto h3 = static_cast<int (D3::*)(int*)>(&D3::m<int>);
auto h4 = static_cast<int (D4::*)(int*)>(&D4::m<int>);
auto wrong = (double)&D0::m<int>;  // error
