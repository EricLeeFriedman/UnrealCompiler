void f(void) {
    auto x = 1;
    auto int y = 2;
    int s = sizeof(auto);                                           // error
    int c = (auto)x;                                                // error
    auto array[] = { 1, 2 };                                        // error
    auto text[] = "text";
    double a = 7;
    {
        auto a = a * a;                                             // error
    }
    auto b = a * a;
}
auto g(int n) { return n; }                                         // error
void h(auto n);                                                     // error
