// Constraints order two function templates only where their parameters are of the same types.
template <class T> concept Small = sizeof(T) <= 4;
template <class U, class... Ts> int f2(U, Ts*...);
template <Small U, class... Ts> int f2(U, Ts...);
template <class U, class... Ts> int f3(U, Ts*...);
template <class U, class T, unsigned long long N> int f3(U, T (&)[N]);
template <class U, class... Ts> int f4(U, Ts*...);
template <class T, int N> int f5(T (&)[N]);
template <Small T, int N> int f5(T (&)[N]);
struct S {
    int m;
    int g(int);
};
void calls(int (&a)[3]) {
    f2(1);  // error
    f3(1, a);  // error
    f4(1, &S::m);  // error
    f4(1, &S::g);  // error
    f5(a);
    f2(1, a, 2);
    f4(1, a);
}
