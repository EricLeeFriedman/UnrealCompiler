// (All valid: nothing here is an error.)
namespace std { int make_unique(); struct optional {}; }
namespace a {
using std::make_unique [[clang::annotate("x")]];
using std::optional [[deprecated]];
}
struct Draw { Draw(double) {} bool operator()(int& g) { return ++g < 3; } };
struct Loop {
    double chance;
    int f(int g) {
        double prob = chance;
        int n = 0;
        while (Draw(prob)(g)) ++n;
        if (Draw(prob)(g)) ++n;
        for (; Draw(prob)(g);) ++n;
        return n;
    }
};
template <class T> struct Ref { Ref(T*) {} template <class U> Ref(U) {} };
template <auto F> struct Made {};
template <class M, class T, M T::*F> Ref(Made<F>) -> Ref<M>;
template <class R, class T, class... Args, R (*F)(T, Args...), class U> Ref(Made<F>, U&&) -> Ref<R(Args...)>;
