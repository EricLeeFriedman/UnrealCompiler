template <class T> struct G { G(T); };
template <class T> struct H {};
template <class T> G(T*) -> G<T>;
template <class T> G(T*) -> G<T>; // error
G(char) -> G<char>;
G(char) -> G<char>; // error
G(int) -> H<int>; // error
namespace N { G(int) -> G<int>; } // error
template <class T> G(long) -> G<T>; // error
template <class T, class U = int> G(T, int) -> G<T>;
template <> G(short) -> G<short>; // error
struct S { template <class T> struct In { In(T); }; In(int) -> In<int>; };
