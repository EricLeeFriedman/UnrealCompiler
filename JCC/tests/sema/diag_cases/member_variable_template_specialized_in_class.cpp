struct A {
    template <int N> static constexpr auto x = N;
    template <> constexpr auto x<1> = 7;
    template <class T> static const int w = 5;
    template <class T> static const int w<T*> = 6;
};
static_assert(A::x<1> == 7 && A::x<3> == 3);
static_assert(A::w<int*> == 6 && A::w<int> == 5);
template <class U> struct C {
    template <class T> static constexpr int k = 1;
    template <> constexpr int k<char> = 2;
};
static_assert(C<int>::k<char> == 2 && C<int>::k<int> == 1);
static_assert(A::x<1> == 1);                                        // error
