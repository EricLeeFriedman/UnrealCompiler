// A class whose base or member is assigned by "operator=(T&)" is given "operator=(C&)", whatever else that base or member declares
// that moves.
struct A { int n; A& operator=(A&&) = default; A& operator=(A&) = default; };
struct B { int n; B& operator=(B&&); B& operator=(const B&&); B& operator=(B&); };
struct HoldsA { A a; };
struct HoldsB { B b; };
struct InStruct { struct { B b; }; };
void assign(HoldsA& a, HoldsA& b) { a = b; }
void assign(HoldsB& a, HoldsB& b) { a = b; }
void assign(InStruct& a, InStruct& b) { a = b; }
void assign(HoldsB& a, const HoldsB& b) { a = b; }  // error

// "C(C&) = default;" copies a base from one that is not const, which a constructor template may take where the copy is deleted.
struct L { L(); L(L&&); template <class T> L(T&&); };
struct C : L { L l; C(); C(C&) = default; };
struct HoldsC { C c; HoldsC(); };
void copy(HoldsC& a) { HoldsC b = a; }
