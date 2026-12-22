// "auto (a::*p)(void) = &a::f;" declares a pointer to member, not a function-style cast.
struct a { int& mfn(); };
void fn() {
    int& (a::*v1)(void) = &a::mfn;
    auto& (a::*v2)(void) = &a::mfn;
    auto (a::*v3)(void) = &a::mfn;
}
