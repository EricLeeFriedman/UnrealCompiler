// An enumeration is declared again with the underlying type it had, and with one only if it had one.
enum A1 : int;
enum A1 : short; // error
enum class A2;
enum class A2 : short; // error
enum A3 : int;
enum A3 { a3 }; // error
enum A4 { a4 };
enum A4 : int; // error
enum class A5 : unsigned { a5 };
enum class A5 : int; // error

// Right: the same type however it is written, and "int" for an "enum class" that says nothing.
typedef int Int;
enum B1 : int;
enum B1 : Int { b1 };
enum B1 : signed;
enum class B2;
enum class B2 : int;
enum class B2 { b2 };
enum B3 : unsigned char;
enum B3 : unsigned char { b3 };
namespace N { enum B1 : short; enum B3 { b3 }; }
struct K { enum B1 : char; enum B1 : char { k1 }; enum B3 {}; };
void block() { enum B1 : long { b }; enum class B3 { c }; }
template <class T> struct Each { enum Inner : T; };
template <class T> enum Each<T>::Inner : T { inner };
Each<int> each;
