// A class whose base is the next instance, made as a local.
template <int I> struct Lower : Lower<I - 1> { // error
    int g();
};
int f() {
    Lower<5> d;
    return d.g() + sizeof(d);
}
