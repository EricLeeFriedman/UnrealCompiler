// "&A::operator T" names the one conversion function of the class: a pointer to that member.
struct B {
    operator int();
};

template <typename T>
struct A {
    operator T();
    void take() {
        T (A::*f)() = &A::operator T;
        (void)f;
    }
};

int main() {
    int (B::*g)() = &B::operator int;
    (void)g;
    A<int> a = {};
    a.take();
}
