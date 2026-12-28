// The address of a name ambiguous between two bases, a bit-field for a reference, and a comparison of member pointers of
// unrelated classes.
struct R {
    int& r;
    int x : 3;
    int y;
    static int s(int);
};
struct A {
    int n;
    static int t(int);
};
struct B {
    int n;
    static int t(int);
};
struct AB : A, B {};

auto ambiguous_field = &AB::n;  // error
int (*ambiguous_function)(int) = &AB::t;  // error
int A::*through_base = &AB::A::n;
int AB::*of_base = &A::n;

int bits(R& v) {
    const int& copy = v.x;
    int& whole = v.y;
    int& bit = v.x;  // error
    return copy + whole + bit;
}

bool compare(int A::*a, int B::*b, int AB::*ab, int R::*r) {
    bool same = ab == a;
    same = same && a == nullptr;
    same = same && r == &R::y;
    return same && a == b;  // error
}

template <int (*F)(int)>
struct Call {};
template <int AB::*M>
struct Base {};
Call<&A::t> open;
Call<&AB::t> either;  // error
