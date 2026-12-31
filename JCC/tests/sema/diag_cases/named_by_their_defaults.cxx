// What a class's name or an explicit instantiation does not ask for is no error.
template <class T>
struct trait {
    static const int value = T::value;
};
template <class T, int N = trait<T>::value>
struct A {};
struct B {};
template <class T>
void takes(A<T, 42>, int);

template <class T>
struct Later {
    __attribute__((exclude_from_explicit_instantiation)) int never(T* t) { return t->missing; }
    int always(T* t) { return t->here; }
};
struct Here {
    int here;
};
template struct Later<Here>;

void calls() {
    A<int, 42> a;
    takes(a, 0);
    A<B, 42> b;
    takes(b, 0);
    Here().missing;  // error
}
