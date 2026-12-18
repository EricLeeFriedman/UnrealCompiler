// A constexpr variable given a call of a function that is not constexpr, or a plain read of a
// variable written "T x(y);", is an error.
int plain = 3;
int call();
int& reference();
struct Holder { int value; };
Holder* holder();
constexpr int known() { return 1; }
consteval int made() { return 2; }

constexpr int fine1 = known();
constexpr int fine2(known());
constexpr int fine3 = made();
constexpr int fine4 = sizeof(call());

constexpr auto lam = [](int x) { return x + 1; };
constexpr int fine5 = lam(2);
constexpr int fine6 = [](int x) { return x * 2; }(3);
constexpr int fine9 = __builtin_strlen("abc");
constexpr int fine10 = __builtin_abs(-3);
constexpr int later();
constexpr int later() { return 7; }
constexpr int fine12 = later();
template <class T> constexpr T tpl(T x) { return x; }
constexpr int fine13 = tpl(3);
struct Stat { static constexpr int sq(int x) { return x * x; } };
constexpr int fine14 = Stat::sq(3);

constexpr int bad1 = call();           // error
constexpr int bad2(call());            // error
constexpr int& bad3 = reference();     // error
constexpr int bad4 = holder()->value;  // error
constexpr int bad5(plain);             // error

void function() {
    constexpr int a = known();
    constexpr int b = call();          // error
}

template <class T>
void in_template() {
    constexpr int a = sizeof(T);
}
