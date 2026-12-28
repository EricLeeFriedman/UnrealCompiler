struct N { N(); N(const N&) = delete; };
struct D : N {};
N from_derived = D();                    // error
void thrown_local() { N n; throw n; }    // error
void gone() = delete;
void gone() {}                           // error
struct M { M(); M(const M&) = delete; M(M&&); };
void thrown_movable() { M m; throw m; }
M made_new = M();
void kept();
void kept() {}
struct Base {};
struct Derived : Base {};
Base sliced = Derived();
