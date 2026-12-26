// Class template arguments that no constructor, no member and no deduction guide deduces, and classes deduced that nothing makes.
template <class...> struct List {};
struct Plain { int m; };
template <class T> T&& value();

template <class T> struct Empty {};
auto a1 = Empty(1);  // error
auto a2 = Empty{1, 2};  // error
auto a3 = Empty(Empty<int>{});

template <class T> struct FromPointer { FromPointer(T*, T); };
int* pointer;
auto b1 = FromPointer(1, 2);  // error
auto b2 = FromPointer(pointer, 1.5);  // error
auto b3 = FromPointer(pointer, 2);

template <class T> struct FromList { FromList(List<T>); template <class... Ts> FromList(List<T>, int, Ts...); };
auto c1 = FromList(1);  // error
auto c2 = FromList(1, 2, 3);  // error
auto c3 = FromList(List<char>{});
auto c4 = FromList(List<char>{}, 2, 3);

// The members of an aggregate, unless a guide is written.
template <class T> struct Members { T* first; T second; };
template <class T> struct Untold { int first; };
Members d1{1, 2};  // error
Members d2{pointer, 2};
Members d3{pointer};
Members d4{pointer, 2, 3};  // error
Untold d5{1};  // error
template <class T> struct Guided { T first; T second; };
Guided e1{1, 2};
Guided(int) -> Guided<int>;
template <class T> Guided(List<T>, T) -> Guided<T>;
Guided e2{1, 2};  // error
Guided e3{1};
Guided e4{List<int>{}, 2};  // error

// Deduced, and then no constructor takes them.
template <class T> struct Other { Other(T*); };
template <class T> Other(T) -> Other<T>;
auto f1 = Other(1);  // error
auto f2 = Other{Plain{}};  // error
auto f3 = Other(pointer);

// The same of a class that is named, outside functions.
struct Named { Named(int*, int); };
auto g1 = Named(1, 2, 3);  // error
auto g2 = Named{Plain{}, 1};  // error
int g3 = (Named(pointer, 1), 1);
int g4 = (Named(1, 1), 1);  // error
void with_default(int x = (Named(1, 1), 1));  // error
void with_other(Named n = Named(pointer, 1));

// Only the guides written before.
template <class T> struct Later { Later(T); };
auto h1 = Later(1);
Later(int) -> Later<Plain>;
auto h2 = Later(1);  // error

// In a lambda that stands in no function.
auto i1 = [] { return Named(1, 2, 3); };  // error
auto i2 = [](int q) { Named n(1); return q; };  // error
int i3 = [] { int x = Plain(); return x; }();  // error
struct Holds {
    int member = [] { Named n(1); return 1; }();  // error
    int other = [] { Named n(pointer, 1); return 1; }();
};
