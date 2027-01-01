// "D() = default;" of a class that cannot make a member is deleted, and "D()" uses it.
struct B { B() = delete; int n; };
struct D { D() = default; B b; };
struct Ok { Ok() = default; int n; };
int d = D().b.n; // error
int e() { return D().b.n; } // error
int g() { auto x = D(); return 0; } // error
int h() { return Ok().n; }
