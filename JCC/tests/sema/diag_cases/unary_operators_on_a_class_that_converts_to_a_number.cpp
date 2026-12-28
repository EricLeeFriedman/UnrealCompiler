// A class with no unary operator of its own, but one conversion to a number, takes the built-in
// unary -, ~ and ! of what it converts to, in a constant.
template <class T, T v> struct C {
    constexpr operator T() const { return v; }
};

template <int N> struct Holder {
    static const int value = N;
};

static_assert(Holder<-C<int, 6>{}>::value == -6, "");
static_assert(Holder<~C<int, 6>{}>::value == -7, "");
static_assert(Holder<!C<int, 6>{}>::value == 0, "");
static_assert(Holder<!C<int, 0>{}>::value == 1, "");

template <int N> void use() {
    Holder<-C<int, 6>{}> a = {};
    Holder<!C<int, 6>{}> b = {};
    Holder<N || C<int, 6>{}> c = {};
    (void)a;
    (void)b;
    (void)c;
}

int main() {
    use<10>();
    return 0;
}
