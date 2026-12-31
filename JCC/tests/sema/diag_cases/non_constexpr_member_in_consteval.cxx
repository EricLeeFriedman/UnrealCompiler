// A consteval constructor that calls a member of its class template that is not constexpr, as
// format-string checks do.
template <class T>
struct Checked {
    consteval Checked(const char* s) {
        if (s[0] == '%') Fail("not enough arguments");
        Ok();
    }
    void Fail(const char*) {}
    constexpr void Ok() {}
};
void take(Checked<int>);
void use() {
    take("x");
    take("%d");  // error
}
