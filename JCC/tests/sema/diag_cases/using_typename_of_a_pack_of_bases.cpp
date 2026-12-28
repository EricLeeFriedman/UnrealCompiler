// "using typename T::type...;" names the member type of the bases the pack stands for.
struct B { typedef int type; };

template <typename... T> struct C : T... {
    using typename T::type...;
    void f() {
        type value = 1;
        int& r = value;
        (void)r;
    }
};

template struct C<B>;

int main() {
    C<B> c;
    c.f();
}
