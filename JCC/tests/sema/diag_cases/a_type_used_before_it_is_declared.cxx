// A type that is declared only further on, or only where it is not looked for.
B first;  // error
void takes(C* c);  // error
struct A { D member; };  // error
struct B { int x; };
struct C {};
struct D {};
template <class T> struct Box { T held; };
T stray;  // error
namespace N { E early; }  // error
namespace N { struct E {}; }
struct Later;
Later* pointer;
struct Later {};
struct Node { Node* next; struct Inner* in; };
class F { friend class G; void f(struct H* h); };
struct G {}; struct H {};
B fine; D also;
