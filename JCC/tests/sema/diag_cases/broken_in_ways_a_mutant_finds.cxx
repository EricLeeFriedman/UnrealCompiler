__attribute__((selectany)) int any_one = 7;
__attribute__((selectany)) int any_one = 7;  // error
__attribute__((selectany)) extern const int other_one;
__attribute__((selectany)) extern const int other_one = 1;
struct H {
    int (H::*F)(int);
    int Run(int x) { return (this.*F)(x); }  // error
    int Right(int x) { return (this->*F)(x) + ((*this).*F)(x); }
};
struct R {
    const int& r;
    R(const int& p) : r(p, p) {}  // error
};
