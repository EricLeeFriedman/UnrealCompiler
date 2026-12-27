// A type that needs the same type of the next instance, with no end to them.
template <int I> struct count { using type = typename count<I - 1>::type; }; // error
template <> struct count<0> { using type = void; };
template <int I> auto foo() -> typename count<I>::type {}
int run() {
    foo<20>();
    foo<-1>();
    return 0;
}
