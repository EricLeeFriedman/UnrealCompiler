void gone() __attribute__((unavailable));
void use() {
    gone(); // error
}
struct __attribute__((unavailable)) Whole {
    void inside() { gone(); }
};
int counted() __attribute__((unavailable));
int defaulted(int x = counted()) __attribute__((unavailable));
void two(int);
void two(char) __attribute__((unavailable));
void calls() { two(1); }
namespace old __attribute__((unavailable)) {
void inside() { gone(); }
}
// A use where it is judged whether the code is well-formed: it is not.
struct Marked {
    void f() __attribute__((unavailable));
    void g();
};
template<class T> concept CallsF = requires(T t) { t.f(); };
template<class T> concept CallsG = requires(T t) { t.g(); };
static_assert(!CallsF<Marked> && CallsG<Marked>);
template<class T> constexpr auto pick(T* t, int) -> decltype(t->f(), 1) { return 1; }
template<class T> constexpr long pick(T* t, long) { return 2; }
static_assert(sizeof(pick(static_cast<Marked*>(nullptr), 0)) == sizeof(long) && pick(static_cast<Marked*>(nullptr), 0) == 2);
