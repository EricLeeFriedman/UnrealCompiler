// An object made from one whose class has the constructor's parameter as a private base, or twice.
struct A { int v; A(); };
struct Hidden : private A { void inside(); friend void allowed(Hidden); };
struct Left : A {};
struct Right : A {};
struct Twice : Left, Right {};
struct FromRef { FromRef(A&); FromRef(A&, int); FromRef(int, const A*); };
struct FromConst { FromConst(const A&); };
struct Kept : protected A { void inside(); };
struct Both { Both(const Hidden&); Both(const A&); };
struct Any { template <class T> Any(T&&); Any(const A&); };
void value(A);
void made(const FromConst&);
void both(Both);
void any(Any);

void t1(Hidden h) { A a = h; }                    // error
void t2(Twice h) { A a(h); }                      // error
void t3(Hidden h) { FromRef f(h); }               // error
void t4(Twice h) { FromRef f(h, 2); }             // error
void t5(Hidden h) { FromRef f(1, &h); }           // error
void t6(Hidden h) { FromConst f = h; }            // error
void t7(Hidden h) { value(h); }                   // error
void t8(Twice h) { value(h); }                    // error
void t9(Hidden h) { made(h); }                    // error
void t10(Hidden h) { (void)(A)h; }                // error
void t11(Twice h) { (void)static_cast<A>(h); }    // error
void t12(Hidden h) { (void)FromRef(h); }          // error
A t13(Hidden h) { return h; }                     // error
FromConst t14(Kept h) { return h; }               // error
void t15(Hidden h) { A* a = new A(h); }           // error
void t16(Hidden h, void (*f)(A&)) { f(h); }       // error
void t17(Hidden h, void (*f)(A)) { f(h); }        // error
struct Member { A a; Member(Hidden h) : a(h) {} };  // error
struct Based : A { Based(Hidden h) : A(h) {} };     // error

void Hidden::inside() {
    A a = *this;
    A b(*this);
    FromRef f(*this);
    made(*this);
    value(*this);
}
void Kept::inside() {
    A a = *this;
    made(*this);
}
void allowed(Hidden h) {
    A a = h;
    FromRef f(h);
}
void fine(Hidden h, Left l, Twice t) {
    both(h);
    any(h);
    Any any(h);
    A a = l;
    A b = static_cast<Left&>(t);
    FromConst c = l;
    FromConst d((const A&)h);
    A* e = (A*)&h;
}
