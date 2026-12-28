struct Incomplete;
template <class T> auto g(T* p, int n) -> decltype(p + n);
template <class T> auto g(T* p, int n) -> decltype(p - n);
template <class T> auto g(T* p, int n) -> decltype(n + p);
template <class T> void g(T* p, int n);
int main() {
    g<Incomplete>(nullptr, 0);
    return 0;
}
