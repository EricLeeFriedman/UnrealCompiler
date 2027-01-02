// A qualified definition of another kind than the declaration.
namespace N { struct X; enum E : int; struct A; template<class T> struct Ok; }
enum N::X {};  // error
struct N::E {};  // error
template<int I> struct N::A {};  // error
template<class T> struct N::Ok {};
