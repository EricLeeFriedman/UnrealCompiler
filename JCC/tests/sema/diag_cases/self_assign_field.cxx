// flags: -Wself-assign-field -Werror
// "this->m = m" and a class member assigned to itself are warned of as "m = m" is.
struct V { float x; };
struct S {
    int k;
    V v;
    void g(S& o) {
        this->k = k; // error
        k = this->k; // error
        v = v; // error
        this->v = v; // error
        o.k = o.k;
        o.v = o.v;
    }
};
