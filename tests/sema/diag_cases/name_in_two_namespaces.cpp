// A name found in two namespaces that using-directives make visible together is an error, unless both name one entity or
// functions, [namespace.udir]/6, [namespace.qual]/2.
namespace A { struct T {}; int v; void f(int); struct Both {}; typedef int Int; struct Hidden {}; }
namespace B { struct T {}; int v; void f(char*); void Both(int); typedef int Int; struct Hidden {}; void Hidden(int); }

namespace uses {
using namespace A;
using namespace B;
T* t;               // error
Int same_type;
A::T* one;
void body() {
    v = 1;          // error
    f(1);
    f(nullptr);
    Both(1);        // error
    A::v = 1;
    int v = 2;
    v = 3;
}
struct Class {
    int v;
    int member() { return v; }
};
struct T {};
T* nearer;          // (the namespace's own hides both)
}
int qualified = uses::v;    // error
uses::T own;

// The names of a directive count as declared in the namespace around both: a nearer one hides them.
namespace Outer {
int n;
namespace Named { int n; int m; }
namespace Inner {
using namespace Named;
int m;
int first = n;      // error
int second = m;
}
}

// Before "::" and after "using namespace" only what can stand there counts.
namespace Names { namespace Sub { struct S {}; } struct Kind { static int member; }; }
void Sub();
struct Name {};
namespace Names { namespace Name { struct InName {}; } }
using namespace Names;
Sub::S before_colons;
void Kind(int);
int kind = Kind::member;
using namespace Name;
namespace Alias = Name;
InName in_name;

// One entity by several ways.
namespace Again { using A::T; using A::v; namespace AliasOfA = A; }
namespace Twice {
using namespace A;
using namespace Again;
T* t;
int* p = &v;
}
inline namespace Version { struct Inlined {}; }
Inlined inlined;
namespace { int unnamed; }
int from_unnamed = unnamed;

// A class or an enumeration declared before its definition, and an alias of it elsewhere written between the two: one type.
namespace declared_first {
class Later;
enum class Sort : int;
}
using Later = declared_first::Later;
using Sort = declared_first::Sort;
namespace declared_first {
class Later { public: int k; };
enum class Sort : int { a };
}
using namespace declared_first;
int of_later(Later* x) { return x->k; }
Sort of_kind() { return Sort::a; }
