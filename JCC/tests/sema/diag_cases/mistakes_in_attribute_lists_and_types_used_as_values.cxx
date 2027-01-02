// Small mistakes in otherwise valid files: punctuation in attribute lists, a type where a value belongs, and a few one-line rules.
struct __attribute__((&unused)) Amp {};  // error
[[omp.directive(parallel)]] int dotted;  // error
[[gnu->noinline]] void arrow();  // error
[[...]] int lone;  // error
[[gnu::aligned(alignof(double)]]) int crossed;  // error
[[gnu::aligned(8), gnu::unused]] int listed;
int spaced __attribute__((unused, aligned(8), ));
struct __attribute__((aligned("s"))) Text {};  // error
struct __attribute__((aligned(1.5))) Fraction {};  // error
struct __attribute__((aligned(sizeof(int) * 2))) Sized {};
template <int, int> void pair();
void values() {
    pair<1, 2>();
    pair<int, &int>();  // error
}
int alignment = __alignof(&int);  // error
void word() { if (void) {} }  // error
void words() {
    int x = int();
    int y = -int(1);
    auto n = sizeof(int *) + x + y;
    if (bool{}) {}
}
int whole[2 + 1];
int part[2 + 1.5];  // error
void listing() throw(0);  // error
void nothing() throw();
static_assert(sizeof(int) > 0, {});  // error
static_assert(sizeof(int) > 0, "int");
struct Ended { ~Ended(); };
typedef int Number;
void ended(Ended e, Number n) {
    e.~Ended();
    n.~Number();
    e.~Ended(0);  // error
}
struct Fixed {
    constexpr int one();
    int two();
    int two(int);
};
int Fixed::one() { return 1; }  // error
int Fixed::two() { return 0; }
int Fixed::two(int) { return 0; }
namespace still_right { __attribute__((aligned("a"[0] - 89))) int of_a_letter; }
