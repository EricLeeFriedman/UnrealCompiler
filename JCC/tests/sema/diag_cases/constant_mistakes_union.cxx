// A member of a union read while the union has another, in a function run as a constant.
union Number {
    int whole;
    float part;
};
constexpr int wrong() { Number n{1}; n.part = 1.0f; return n.whole; }
constexpr float never() { Number n{1}; return n.part; }
constexpr int right() { Number n{1}; n.part = 1.0f; n.whole = 2; return n.whole; }
constexpr float also() { Number n{1}; n.part = 1.0f; return n.part; }
constexpr int a = wrong(); // error
constexpr float b = never(); // error
constexpr int c = right();
constexpr float d = also();
static_assert(wrong() == 1); // error
void runtime() { Number n{1}; float f = n.part; }
