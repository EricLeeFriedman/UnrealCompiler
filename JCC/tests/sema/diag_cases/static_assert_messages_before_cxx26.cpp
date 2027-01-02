struct Text { const char* text; constexpr int size() const { return 1; } constexpr const char* data() const { return text; } };
constexpr Text text{"x"};
static_assert(true, text);
static_assert(true, "a" "b");
static_assert(true, 5); // error
template <class T> void f() { static_assert(sizeof(T) != 0, T{"y"}); }
