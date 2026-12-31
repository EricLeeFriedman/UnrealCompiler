// A constant evaluation that makes a class parameter of a constructor from a string.
struct Text {
    const char* p;
    constexpr Text(const char* s) : p(s) {}
};
struct Holder {
    Text text;
    constexpr explicit Holder(Text t) : text(t) {}
};
consteval int check(int x) {
    Holder h("{}");
    if (x != 0 && h.text.p[0] == '{') throw 1;
    return 0;
}
constexpr int right = check(0);
constexpr int wrong = check(1);  // error
static_assert(check(0) == 0);
static_assert(check(0) == 1);  // error
