// A friend declaration does not hide a class template declared before it: its name alone is still not a type.
template<class T> class TBox;
struct Holder {
    template<class U> friend class TBox;
};
template<class T> class TBox {
public:
    TBox();
    TBox(T*);
    T* Get();
};
template<class T> TBox(T*) -> TBox<T>;
struct Source { TBox<int>* Get(); };

void f(Source s, int* x) {
    if (TBox* Object = s.Get()) {}  // error
    TBox* p = nullptr;              // error
    TBox deduced(x);
    TBox<int>* ok = nullptr;
}
