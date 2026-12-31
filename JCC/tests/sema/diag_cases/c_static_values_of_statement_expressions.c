// A statement expression is a constant where it declares no variable, and an address given to a member of its own size is one too.
int g(void);
int called = g() + 1;  // error
void f(void) {
    static int variable = ({ int x = 3; x; });  // error
    static int enumerator = ({ enum { A = 3 }; A; });
    static int checked = ({ _Static_assert(1, ""); 3; });
    static int type = ({ typedef int T; (T)3; });
}
int u;
struct { struct { long long a, b; } p; short s; } inner = { (long long)&u, (long long)&u };
struct { long long a[2]; short s; } array = { (long long)&u, (long long)&u };
struct { union { long long s; short t; }; short v; } anonymous = { (long long)&u, 1 };
struct { long long a; short s; } small = { (long long)0, (long long)&u };  // error
