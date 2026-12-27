// Instances that need one another for many levels, and end, are no error.
template <int I> struct count { static constexpr int value = count<I - 1>::value + 1; };
template <> struct count<0> { static constexpr int value = 0; };
static_assert(count<900>::value == 900);
template <int I> struct Lower : Lower<I - 1> {};
template <> struct Lower<0> { int last; };
static_assert(sizeof(Lower<1020>) == 4);
template <int I> auto g() {
    if constexpr (I == 0) return 1;
    else return g<I - 1>() + 1;
}
int from_g = g<200>();  // (1,020 in an optimised build; the frames of a debug one are several times as large)
template <int I> void f() {
    if constexpr (I < 1000) f<I + 1>();
}
void h() { f<0>(); }
