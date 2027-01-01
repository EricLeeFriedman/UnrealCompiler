namespace std {
template <class T> struct vector {};
template <class T> struct initializer_list { const T* a; const T* b; };
void in(vector<int> v);
}
struct V {
    V(initializer_list<int> l); // error
    V(std::initializer_list<long> l);
    void f(vector<int> l); // error
    void g(std::vector<int> l);
};
template <class T> struct W {
    W(initializer_list<T> l) {} // error
};
vector<int> x; // error
std::vector<int> y;
