// A class's constant whose initializer calls a function that is no template with template arguments, or with too few: said of the call.
struct A { static constexpr auto test() { return 1; } static constexpr int s = test< 1 >(); };  // error
struct A2 { static constexpr int test() { return 1; } static constexpr int s = test< 1 >(); };  // error
struct A3 { static constexpr int test() { return 1; } static const int s = test< 1 >(); };  // error
struct A4 { static constexpr int test(int) { return 1; } static constexpr int s = test(); };  // error
