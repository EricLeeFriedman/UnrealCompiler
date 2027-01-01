// "a == b" of two instances that no operator takes is an error, though the template was declared ahead of its definition
// (as std::vector is).
template<class T> struct V;
template<class T> struct V { T t; };
template<class T> bool operator==(const V<T>&, const V<T>&);
struct Later;
void f() {
    V<int> a, c;
    V<float> b = {};
    a == c;
    a == b;    // error
}
