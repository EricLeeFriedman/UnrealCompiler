// static_assert and case values that evaluate something no constant expression may.
int plain = 1;
int not_constexpr() { return 1; }
constexpr int is_constexpr() { return 1; }
constexpr int* address(int& r) { return &r; }

static_assert(plain == 1);                  // error
static_assert(not_constexpr() == 1);        // error
static_assert(1 / 0);                       // error
static_assert(1 << 40);                     // error
static_assert(2147483647 + 1);              // error
static_assert(is_constexpr() == 1);
static_assert(address(plain) == &plain);
static_assert(sizeof(plain) == sizeof(int));
static_assert(sizeof(int) == 4 || 1 / 0);
static_assert(0xffffffffu + 1u == 0);

void function(int parameter) {
    const int three = 3;
    int local = 2;
    static_assert(parameter > 0);           // error
    static_assert(three == 3);
    switch (parameter) {
        case three: break;
        case local: break;                  // error
        case plain + 1: break;              // error
        default: break;
    }
}
