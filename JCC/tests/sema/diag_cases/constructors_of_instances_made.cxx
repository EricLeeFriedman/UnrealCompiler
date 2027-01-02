// What a member or base initializer of a class template's constructor makes, and the constructors only a member, a base or a
// variable of the file uses.
template<class T> struct Assigns { T r; Assigns() { r = ""; } };                          // error
template<class T> struct AssignsOne { T r; AssignsOne(int) { r = ""; } };                 // error
template<class T> struct AssignsTwo { T r; AssignsTwo(int) { r = ""; } };                 // error
template<class T> struct AssignsThree { T r; AssignsThree(int) { r = ""; } };             // error
template<class T> struct AssignsFour { T r; AssignsFour(int) { r = ""; } };               // error
template<class T> struct AssignsFive { T r; AssignsFive() { r = ""; } };                  // error
template<class T> struct Unused { T r; Unused(int) { r = ""; } Unused() {} };
Assigns<int> a;
AssignsOne<int> b(1);
struct Member { AssignsTwo<int> m{1}; Unused<int> n; Member() {} };
template<class T> struct Base : AssignsThree<T> { Base() : AssignsThree<T>(1) {} };
template<class T> struct Held { AssignsFour<T> m = 1; Held() {} };
struct Plain { AssignsFive<int> m; Plain() {} };
Base<int> c;
Held<int> d;

template<class T> struct Ref { T& r; Ref(const T& t) : r{t} {} };                         // error
template<class T> struct Pointer { T* r; Pointer(const T* t) : r{t} {} };                 // error
template<class T> struct Array { int a[3]; Array(T t) : a{t, t} {} };                     // error
struct One { One(int); };
template<class T> struct TwoGiven : One { TwoGiven(T t) : One(t, t) {} };                 // error
template<class T> struct Narrows : One { Narrows(T t) : One{t} {} };                      // error
template<class T> struct Fine : One {
    T& r;
    const T& c;
    T* p;
    T a[2];
    unsigned u;
    Fine(T& t) : One{t}, r{t}, c{t}, p{&t}, a{t, t}, u{sizeof(T)} {}
};
template<class... B> struct All : B... { template<class... A> All(A... a) : B(a)... {} };
int i;
Ref<int> e(i);
Pointer<int> f(&i);
Array<int> g(1);
Array<double> h(1.5);
TwoGiven<int> j(1);
Narrows<double> k(1);
Narrows<int> l(1);
Fine<int> m(i);
All<One> n(1);
