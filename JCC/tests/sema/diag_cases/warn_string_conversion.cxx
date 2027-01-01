// flags: -Werror -Wstring-conversion
void f() {
    bool b = "x"; // error
    if ("y") {} // error
    while (!"z") {} // error
    bool d = !"msg"; // error
    int x = 0; if (x && "m") {}
    x = "a" ? 1 : 2; // error
    (void)(x || "n"); // error
    static_assert(true, "");
    const char* p = "q"; (void)p;
}
