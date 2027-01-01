// flags: -Werror -Wglobal-constructors -Wexit-time-destructors
// Variables whose making or ending runs code (clang 20 says each; one in a template is not looked at).
struct D { ~D(); };  // plain-data-ok: the case is of a type with a destructor
struct C { C(); };  // plain-data-ok: the case is of a type with a constructor
struct K { constexpr K() {} };  // plain-data-ok: the case is of a type with a constructor
struct A { int x; };
struct M { D d; };
int f();
D d; // error
C c; // error
K k;
A a = {1};
M m; // error
int i = f(); // error
int j = i; // error
int n = 1;
const char* s = "x";
D ds[2]; // error
static C sc; // error
namespace { D ad; } // error
void g() { static D ld; static C lc; thread_local D td; D loc; static int li = f(); } // error
struct T { static D td; static C tc; };
D T::td; // error
C T::tc; // error
template<class X> struct U { static D u; };
inline D id; // error
extern D ed;
D& rd = d;
C* pc = &c;
constexpr K ck;
struct Mx { Mx() = default; Mx(const Mx&) = delete; };  // plain-data-ok: the case is of a type with a constructor
static Mx mx;
struct Kept { Kept(); constexpr ~Kept() {} };  // plain-data-ok: the case is of a type with a destructor
[[clang::no_destroy]] D kept;
Kept quiet_end;
