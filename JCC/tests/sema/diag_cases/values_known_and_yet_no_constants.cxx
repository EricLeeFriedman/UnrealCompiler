// A value the compiler knows is no constant where it is read from a const object, a const array or a const floating variable that is not
// constexpr: it narrows in braces, and stands where no constant is needed only. A long double narrows to a double, which is as wide.
struct S { int m; int n : 4; };
const S plain = {3, 1};
constexpr S known = {3, 1};
const int number = 3;
const double real = 2;
constexpr double pi = 3;
const long double wide = 2;
constexpr long double two = 2;
long double measured();

char c1{plain.m};  // error
char c2{known.m};
char c3{number};
char c4{plain.m + 0};  // error
char c5{(plain.m)};    // error
int c6{plain.m};
double c7{plain.m};       // error
double c8{wide};          // error
double c9{two};
double c10{2.0L};
double c11 = {measured()};  // error
double c12 = measured();
double c13{static_cast<double>(measured())};
long double c14{measured()};
long double c15{real};
float c16{real};  // error
float c17{pi};
char c18{plain.m > 1 ? 1 : number};  // error
short c19[] = {1, static_cast<short>(plain.m), plain.m};  // error

struct Part { char c; double d; };
Part p1{plain.m, 1};  // error
Part p2{known.m, two};
Part p3{1, wide};  // error
struct Made { Made(double); };
Made m1{wide};  // error
Made m2(wide);

static_assert(real == 2);           // error
static_assert(pi == 3);
static_assert((int)real == 2);      // error
constexpr double twice = real * 2;  // error
constexpr double more = pi * 2;
const double less = real / 2;
static_assert(static_cast<int>(pi) == 3);
struct Held { static constexpr float x = 2; static const int k = 3; };
constexpr float held = Held::x * 2;
char h1{Held::k};

constexpr double inside(double x) {
    const double y = x * 2;
    const double z = y;
    if (z == 4) return y;
    return z + 1;
}
static_assert(inside(2) == 4);
constexpr int given(const double x) { return x == 2 ? 1 : 0; }
static_assert(given(2) == 1);

int conditions(int x) {
    const S local = {3, 1};
    if constexpr (plain.m == 3) x += 1;  // error
    if constexpr (known.m == 3) x += 2;
    if constexpr (local.m == 3) x += 4;  // error
    if constexpr (number == 3) x += 8;
    short s{local.m};  // error
    return x + s;
}

template <class T> int in_template() {
    const S local = {3, 1};
    constexpr S fixed = {3, 1};
    const T value = 3;
    T a{local.m};  // error
    T b{fixed.m};
    char c{value};
    return a + b + c;
}
int used = in_template<char>();
