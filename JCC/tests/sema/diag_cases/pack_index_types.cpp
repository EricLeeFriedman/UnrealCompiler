// "Ts...[N]" where a type stands, and a template's name in a class nested in one derived from it.
template<class... T> struct W { using first = T...[0]; using last = T...[sizeof...(T) - 1]; };
static_assert(__is_same(W<short>::first, short));
static_assert(__is_same(W<short, long>::last, long));
template<class... T> using at0 = T...[0];
template<class... A> using mfront = at0<A...>;
template<unsigned N, class... T> using at = T...[N];
static_assert(__is_same(mfront<char*, int>, char*));
static_assert(__is_same(at<1, char, long long>, long long));
static_assert(__is_same(at<0, char, long long>, long long)); // error
template<class D> struct base {
    struct sched { constexpr explicit sched(base* l) noexcept : loop(l) {} base* loop; };
};
struct run_loop : base<run_loop> {
    struct scheduler : sched {
        constexpr scheduler(base* l) noexcept : sched{l} {}
    };
};
struct other : base<int> {
    struct scheduler : sched { base* q; };
};
static_assert(__is_same(decltype(other::scheduler::q), base<int>*));
