// A constrained template beats the pack-only template of the same name where both fit exactly.
template <class T>
concept Sized = sizeof(T) >= 1;
struct Bad {};
struct Good {};
template <template <class...> class C, Sized R, class... A>
constexpr Good h(R&&, A&&...) { return {}; }
template <template <class...> class C, class... A>
constexpr Bad h(A&&...) { return {}; }
template <class T>
struct W {};
void test() {
    int in[2] = {1, 2};
    Good g = h<W>(in);
    (void)g;
}
