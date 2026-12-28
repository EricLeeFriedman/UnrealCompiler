// A constexpr variable that holds a pointer to a data member, or a constexpr function that returns
// one, gives the same template argument as writing the member's address.
struct X {
    int x;
    int y;
};

template <int X::*mp> int get(X &o) { return o.*mp; }

constexpr int X::*getMP() { return &X::y; }
constexpr int X::*mptr = getMP();
constexpr int X::*first = &X::x;

int viaVariable(X &o) { return get<mptr>(o); }
int viaFirst(X &o) { return get<first>(o); }
int viaFunction(X &o) { return get<getMP()>(o); }
int written(X &o) { return get<&X::y>(o); }

int main() {
    X o = {1, 2};
    return viaVariable(o) + viaFirst(o) + viaFunction(o) + written(o);
}
