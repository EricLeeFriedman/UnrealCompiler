// "Misspelt<T> x;" declares x: one error, and none for what uses x.
struct A {};
void f(A a) {
    Lerp<A> KeyLerp;  // error
    KeyLerp.Get(a);
    Missing<A>* p = nullptr;  // error
    p->x = 1;
    Arr<A> Both{};  // error
    Both.Add(1);
}
