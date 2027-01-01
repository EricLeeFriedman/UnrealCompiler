// A private variable template is no more accessible than any other member.
class B { template <class T> static int v; friend int ok(B&); public: template <class T> static int u; };
template <class T> int B::v = 1;
template <class T> int B::u = 1;
int i(B& a) { return a.v<int>; } // error
int j() { return B::v<int>; } // error
int ok(B& a) { return a.v<int> + B::v<int>; }
int l(B& a) { return a.u<int> + B::u<int>; }
