// Errors that only an instance has: a loop over what has no begin, and a returned call that no function takes in a
// variadic function whose return type is deduced from it.
template<class T> auto member(T* p) -> decltype(p->m) { return p->m; }
struct Range { int* begin() const; int* end() const; };
int* begin(struct Other&);
int* end(struct Other&);
struct Has { int m; };

template<class T> void loop(const T& t) {
    for (auto&& v : t) {}  // error
}
template<class... A> decltype(auto) forward_all(A... a) {
    return member(a...);  // error
}
template<class... A> auto forward_again(A... a) {
    return member(a...);
}
template<class T> void fine_loop(const T& t) {
    for (auto&& v : t) {}
}

void f(int* no, Has* yes, Range r) {
    loop([] {});
    forward_all(no);
    forward_again(yes);
    fine_loop(r);
}
