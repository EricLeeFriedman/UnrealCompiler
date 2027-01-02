// "__is_base_of" of a derived class that is only declared.
struct A {}; struct B; class U;
bool x1 = __is_base_of(A, B);  // error
bool x2 = __is_base_of(B, A);
bool x3 = __is_base_of(int, B);
bool x4 = __is_base_of(B, B);
bool x5 = __is_base_of(A, A);
// (Of a union, only declared or not, the answer is known: it is no base and has none.)
union C;
union D { int a; };
bool x6 = __is_base_of(C, B);
bool x7 = __is_base_of(A, C);
bool x8 = __is_base_of(D, B);
