// Lists in braces that hold more than what they make takes, or that make something a reference cannot be bound to; a class with a base,
// a union, "new T[n]", parentheses around an aggregate's values, and "auto".
namespace std {
template <class E>
class initializer_list {
    const E* first;
    const E* last;

public:
    unsigned long long size() const { return last - first; }
};
}  // namespace std
struct Agg { int a; double b; };
struct Der : Agg { int r; };
struct Nothing {};
struct Over : Nothing { int k; };
struct Nest { Agg x; int y[2]; Agg z; };
struct Text { char s[4]; int n; };
struct Unnamed { int a; union { int b; float c; }; int d; };
struct Bits { int a : 3; int : 2; int b; };
union U { int i; float f; };
enum class Small : unsigned char { x = 3 };
struct Ct { int k; Ct(int a) : k(a) {} };
struct HoldsCt { Ct c; int d; };
struct HoldsHolder { HoldsCt h; int e; };
struct HoldsRef { int& r; int n = 1; };
struct Listed { Listed(std::initializer_list<int>) {} };
struct HoldsListed { Listed l; int d; };
extern int n;

void too_many() {
    Der a{{1, 2}, 3, 4};  // error
    Der b{1, 2, 3, 4};  // error
    Der c{{1, 2, 3}, 4};  // error
    U d{1, 2};  // error
    U e{.i = 1, .f = 2};  // error
    Agg f({1, 2, 3});  // error
    Over g{1};  // error
    Unnamed h{1, 2, 3, 4};  // error
    Unnamed i{1, {2, 3}, 4};  // error
    Bits j{1, 2, 3};  // error
    char k[] = {"abc", "d"};  // error
    const int(&l)[2] = {1, 2, 3};  // error
}

void made_by_new() {
    (void)new int[2]{1, 2, 3};  // error
    (void)new Agg[1]{{1, 2}, {3}};  // error
    (void)new Small{4.5};  // error
    (void)new int({1});  // error
}

void in_parentheses() {
    Agg a(1, 2, 3);  // error
    Agg b("a", 1);  // error
    (void)Agg("a", 1);  // error
    (void)new Agg(1, 2, 3);  // error
    Text c(n, 1);  // error
    int d({1});  // error
    (void)int({1});  // error
}

void enumerations() {
    Small a{300};  // error
    Small b{4.5};  // error
    Small c{n};  // error
}

void references() {
    int& a = {5};  // error
    int(&b)[2] = {1, 2};  // error
    Agg& c = {1, 2};  // error
    Agg& d = {};  // error
    Der whole{};
    int& e = {n};
    Agg& f = {whole};
    Agg&& g = {1, 2};
    const int& h = {5};
    const int(&j)[3] = {1, 2, 3};
    const Agg(&k)[] = {{1, 2}, {3, 4}};
    typedef const int Row[2];
    Row(&l)[2] = {{1, 2}, {3, 4}};
    int(&&m)[2] = {1, 2};
    Ct&& i = {2.5};  // error
}

void deduced() {
    auto a{1, 2};  // error
    auto b = {1, 2.0};  // error
    auto c{{1}};  // error
    auto d = {{1}};  // error
    auto e{1};
    auto f = {1, 2};
    auto g = {"a", "bcd"};
    const auto h = {n, 1};
}

void left_out() {
    HoldsCt a{};  // error
    HoldsCt b = {{1}};
    HoldsHolder c{};  // error
    HoldsHolder d{1, 2};
    HoldsRef e{};  // error
    HoldsRef f{n};
    HoldsCt g[2]{{1}};  // error
    HoldsListed h{};
    (void)new Listed[2]{};
    (void)HoldsCt{};  // error
}

void enough() {
    Der a{1, 2, 3};
    Der b{{1, 2}, 3};
    Der c{Agg{1, 2}, 3};
    Der d{a};
    Over e{{}, 1};
    Nest f{1, 2, 3, 4, 5, 6};
    Nest g{{1}, {2, 3}, 4};
    Unnamed h{1, 2, 3};
    Unnamed i{1, {2}, 3};
    Bits j{1, 2};
    U k{1};
    Small l{4};
    Small m{Small::x};
    Agg o(1, 2);
    Agg p(1);
    Text q("abc", 1);
    char r[] = {"abc"};
    const char* s[] = {"abc", "d"};
    Agg t({1, 2});
    (void)new int[2]{1, 2};
    (void)new int[n]{1, 2, 3};
    (void)new int[]{1, 2, 3};
    (void)new int[2][2]{{1, 2}, {3, 4}};
    (void)new char[4]{"abc"};
}

template <class T>
void in_template() {
    T a{1, 2, 3};
    T& b = {1};
    auto c = {T(), 1};
    (void)new T[1]{1, 2};
}
