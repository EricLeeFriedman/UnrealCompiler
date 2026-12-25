// What a header states is checked also where only source files are (--check-sources).
static_assert(sizeof(int) == 4);
static_assert(sizeof(int) == 5);
template <class T> struct Small { static_assert(sizeof(T) < 5); T value; };
// "Whole<T>" is told by whether "sizeof(T)" can be formed.
struct Root {};
struct Leaf : Root { int value; };
struct Other { int value; };
struct Unknown;
template <class T, int = sizeof(T)> char (&whole(int))[2];
template <class T> char (&whole(...))[1];
template <class T> struct Pointer { static_assert(sizeof(whole<T>(1)) != 2 || __is_base_of(Root, T)); T* to; };
