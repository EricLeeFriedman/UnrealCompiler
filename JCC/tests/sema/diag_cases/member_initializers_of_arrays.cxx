// A reference member is bound to something, and one array is no value for another.
struct Unbound { int& r; Unbound() : r() {} }; // error
struct Braced { int& r; Braced() : r{} {} }; // error
struct Copied { int d[2]; int a[2]; Copied() : a(d) {} }; // error
struct Text { char a[4]; Text() : a("abc") {} };
struct Wrapped { char a[4]; Wrapped() : a(("ab")) {} };
struct Zeroed { int a[2]; Zeroed() : a() {} };
struct Listed { int a[2]; Listed() : a{1, 2} {} };
struct Spread { int a[2]; Spread() : a(1, 2) {} };
struct Bound { int d[2]; int (&a)[2]; Bound() : a(d) {} };
struct Pointers { int* p; int x; Pointers() : p(), x() {} };
struct First { int d[2]; void* a[1]; First() : a(d) {} };
struct Taker { Taker(int*); };
struct Taken { int d[2]; Taker a[1]; Taken() : a(d) {} };
struct Rows { int d[2]; int a[1][2]; Rows() : a(d) {} }; // error
