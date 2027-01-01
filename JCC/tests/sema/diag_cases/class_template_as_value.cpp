// A class template named where a value is wanted, without its arguments.
void g(int, int);
template <class X> struct Holder {
    X held;
};
int pick() {
    g(Holder, 1);  // error
    return Holder;  // error
}
