// A list in braces is an argument of a template parameter of class type: the object made of the
// elements, the same as the class written out.
struct S {
    unsigned a;
    unsigned b;
};

struct E {};

template <S s> struct X {
    static constexpr unsigned sum = s.a + s.b;
};

template <E> struct Y {};

template <S s> unsigned fnc() { return s.a * 100 + s.b; }

static_assert(X<{1, 2}>::sum == 3, "");
static_assert(X<S{3, 4}>::sum == 7, "");

template <class T> void use() {
    Y<{}> y = {};
    (void)y;
}

unsigned braced = fnc<{10, 20}>();
unsigned written = fnc<S{10, 20}>();

int main() {
    use<int>();
    return 0;
}
