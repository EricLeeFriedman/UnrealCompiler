template <class T> struct U;
template <class T> struct Y;
template <class T> struct D;
template <> struct D<int> { int v; };
namespace N { struct Hidden {}; }
struct Fine { N::Hidden h; U<int>* p; D<int> d; };
void Object() { U<int> u; }  // error
void Size() { (void)sizeof(Y<char>); }  // error
void Heap() { new Y<int>; }  // error
void Type() { Hidden h; }  // error
