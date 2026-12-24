// A conversion function template whose type no argument gives converts to that type alone, [temp.deduct.conv].
struct Flag {
    template <bool = true> operator bool() const { return true; }
};
int wants_long(long);
int wants_bool(bool);
int either(long);
int either(bool);
void f(Flag b) {
    wants_bool(b);
    either(b);
    wants_long(b);  // error
}
template <int M> int made(int (*)[M] = 0);
int g() {
    return made<2>() + made<0>();  // error
}
