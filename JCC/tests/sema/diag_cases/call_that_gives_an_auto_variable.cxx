// What is wrong with a call is said where it gives an "auto" variable its type, too.
int gone(int) = delete;
struct Text {
    consteval Text(const char* s) {
        if (s[0] == '%') throw 1;
    }
};
int take(Text);
void use() {
    auto a = take("x");
    auto b = gone(1);  // error
    auto c = take("%d");  // error
    (void)a;
    (void)b;
    (void)c;
}
