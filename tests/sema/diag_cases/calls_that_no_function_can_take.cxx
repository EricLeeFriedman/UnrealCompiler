template <class T> concept Big = sizeof(T) > 4;
template <class T> requires Big<T> int big_of(T);
template <class T> int same(T, T);
int plain(int*);
int several(long);
int several(const char*);
int over(int);
int over(char*);
int takes_over(int (*)(int));
int takes_none(int (*)(double));
void apply(int (*f)(long), int);
struct Pair {
    int a, b;
};
int pair(Pair);
int pair(int*);
int number(int);
int number(int*);
int bound(const int (&)[]);
int bound3(int (&)[3]);

// Outside every function.
static_assert(sizeof(plain(1)) == 4);  // error
static_assert(noexcept(plain(1)));     // error
static_assert(sizeof(plain(nullptr)) == 4);
auto trailing2(int* x) -> decltype(plain(x));
struct Members {
    static constexpr Pair zero = {};
};
template <class T> struct Never {
    using Q = decltype(plain(T()));
};
template <class T> auto tried(T t) -> decltype(plain(t));
int tried(...);
template <class T> concept CanPlain = requires(T t) { plain(t); };
static_assert(!CanPlain<int>);

void f() {
    using C = decltype(big_of('a'));   // error
    using D = decltype(big_of(1.0));
    unsigned long long n = sizeof(same(1, 2.0));  // error
    static_assert(sizeof(same(1, 2)) == 4);
    static_assert(sizeof(same(1, 2.0)) == 4);     // error
    tried(1);
    plain({});
    pair({1, 2});
    number({1});
    number({1, 2});                    // error
    takes_over(over);
    takes_over(&over);
    takes_none(over);                  // error
    takes_none(&over);                 // error
    apply(over, 1);                    // error
    int three[3] = {};
    int four[4] = {};
    bound(three);
    bound3(three);
    bound3(four);                      // error
    plain(three);
    several("a");
    n = 0;
}

template <class T> int in_template(T t, int* q) {
    int local = 3;
    plain(q);
    plain(&local);
    return plain(t);                   // error
}
int uses(int* q) { return in_template(q, q) + in_template(2, q); }
