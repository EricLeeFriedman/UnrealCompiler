// A list in braces has no type, and the name of an overloaded function does not say which one: neither can be passed to "...".
struct Plain { int a; };
void takes(int, ...);
void many(int);
void many(char);
void one(int);
void one(int);
int two(int, ...);
int two(double*, int);
template <class T> void made(T);
struct Members {
    void member(int, ...);
    static void either(int);
    static void either(char);
    void calls() {
        member(1, {2});   // error
        takes(1, either); // error
    }
};
void calls(void (*pointer)(int, ...)) {
    takes(1, {2});     // error
    takes(1, {});      // error
    takes(1, {1, 2});  // error
    pointer(1, {2});   // error
    two(1, {2});       // error
    takes(1, many);    // error
    takes(1, &many);   // error
    takes(1, (many));  // error
    two(1, many);      // error
    takes({1}, 2);
    takes(1, one);
    takes(1, &one);
    takes(1, made<int>);
    takes(1, Plain{2});
    takes(1, nullptr);
    takes(1, [] {});
    two(nullptr, {2});
}
template <class T>
void in_a_template(T a) {
    takes(1, a);
}
template <class... A>
void with_a_pack(A... a) {
    takes(a..., 1);
}
void instances() {
    in_a_template(1);
    with_a_pack(1, 2);
}
