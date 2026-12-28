// Valid code: a friend function whose class decltype names, and a parameter's array bound "[*]".
template <typename T> concept C = true;
struct A { template <C T> void f(); void g(); };
auto L = []<C T> {};
A object;
template <typename X>
class Friends {
    template <C T> friend void A::f();
    template <C T> friend void decltype(L)::operator()();
    friend void decltype(object)::g();
    int hidden;
};
Friends<int> made;

int (*fp)(int[][*]) = nullptr;
int bounds(int n, int a[*]);

void after() {
    int x = undeclared;  // error
}
