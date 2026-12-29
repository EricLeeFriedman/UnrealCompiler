// A variable of a namespace written by a function that is run as a constant.
int counter;
constexpr int sets() { counter = 1; return 0; }
constexpr int steps() { ++counter; return 0; }
constexpr int adds(int x) { counter += x; return x; }
constexpr int a = sets(); // error
static_assert(steps() == 0); // error
constexpr int b = adds(1); // error
constexpr int local() { int n = 0; ++n; n += 2; return n; }
static_assert(local() == 3);
void runtime() { int n = adds(2); }
