struct M { M(); M(M&&); M(const M&) = delete; };
struct U { U(); U(U&&); };
struct T { int a; };
void val(M); void val2(U);
void g(M m, U u, const int ci) {
    int x = 0;
    auto l1 = []{ return x; };              // error
    auto l2 = [](){ x = 1; };               // error
    auto l3 = []{ int y = x + 1; };         // error
    auto l4 = []{ throw x; };               // error
    val(m);                                 // error
    val2(u);                                // error
    M a = m;                                // error
    M b(m);                                 // error
    int i = nullptr;                        // error
    auto n;                                 // error
    T t{.b = 1};                            // error
    int& r = static_cast<int&>(ci);         // error
}
