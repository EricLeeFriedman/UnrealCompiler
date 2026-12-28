// "X x;" of a class template with a parameter that has no default and no guide of the template's own has nothing to
// deduce it from.
template <class T> struct X { int v; };
template <class T = int> struct Y { int v; };
template <class... T> struct Z { int v; };
template <class T> struct G { int v; };
G() -> G<int>;
template <int N = 3> struct V { int v; };

int valid() {
    Y y;
    Z z;
    G g;
    V v;
    return y.v + z.v + g.v + v.v;
}

int wrong() {
    X x;            // error
    return x.v;
}

template <class T>
int in_template() {
    X x;
    return x.v;
}
