// Objects made of nothing whose parts nothing makes, and what is wrong in the lists that designated members are made from.
struct OfInt { OfInt(int); };
struct A { OfInt a; int b; };
struct Rows { A x[2]; };
struct Derived : A { int q; };
struct Deleted { Deleted() = delete; Deleted(int); };
struct Const { const int k; int j; };
struct Ref { int& r; };
union Union { OfInt a; int b; };
struct Private { private: Private(); };
struct HoldsPrivate { Private p; };
template <class T> struct Of { T a; };
struct Member { A m; Member() : m() {} }; // error
struct Fine { A m = {1, 2}; };
void take(const A&);
A make() { return A(); } // error
A outside = A(); // error
void from_nothing(int n) {
    A(); // error
    A one = A(); // error
    take(A()); // error
    A(); // error
    new A(); // error
    new A[3]; // error
    new A[3](); // error
    new int[3]();
    new A{1, 2};
    Rows(); // error
    Derived(); // error
    Deleted(); // error
    Const(); // error
    Ref(); // error
    Union(); // error
    HoldsPrivate(); // error
    Of<OfInt>(); // error
    Of<int>();
    Fine();
    A two[2] = {{1}, A()}; // error
    A&& bound = A(); // error
    (void)A(); // error
    new OfInt[n]{1}; // error
    new OfInt[n]{}; // error
    new OfInt[2]{1}; // error
    new OfInt[2]{1, 2};
    new Of<int>[n]{};
}
struct Text { explicit Text(int); Text(const char*); };
struct Two { int v; long w; };
struct Pair { Pair(); Pair(int, int); };
struct Parts { Two m0; Pair m1; int m2; bool m3[2]; const int& m4 = 1; };
struct Named { int a = 1; Text b = "b"; };
union Either { int a; char b; };
struct Outer { int y; Either u; Named z; };
void designated(long long big, const long long& other) {
    Parts a{.m0{1, 2, 3}}; // error
    Parts b{.m0{{1, 2}}}; // error
    Parts c{.m1{{1, 2}, 3}}; // error
    Parts d{.m1 = {1, 2, 3}}; // error
    Parts e{.m1{1}}; // error
    Parts f{.m2{{1}, 2}}; // error
    Parts g{.m2{1, 2}}; // error
    Parts h{.m3{1, 2, 3}}; // error
    Parts i{.m2 = {.v = 1}}; // error
    Parts j{.m2{2.5}}; // error
    Parts k{.m2 = 2.5}; // error
    Parts l{.m1{.v = 1}}; // error
    Parts m{.m0 = {1, 2}, .m1 = {3, 4}, .m2 = {5}, .m3 = {true, false}, .m4{6}};
    Parts n{.m4{big}}; // error
    Parts o{.m0{1}, .m1{}, .m2{}, .m3{}};
    Outer p{.y{1}, .u{.b = 300}}; // error
    Outer q{.y{1}, .u{.b = 3}, .z{1, "a"}};
    Outer r{.y{1}, .u{.b = 3}, .z{1, 2}}; // error
    Outer s{.y{1}, .u{.b = 3}, .z{1, {2}}}; // error
    Named t{.a = 1, .b{3}};
    Named u{.a = 1, .b = {3}}; // error
    Named v{.a = 1, .b = "a"};
    Named w{.b = {}}; // error
}
