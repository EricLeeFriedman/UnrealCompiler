// A constraint on a class of one namespace says nothing of one on a class of the same name in another.
namespace lib {
struct less {};
template <class T, class U>
concept Two = sizeof(T) > 1 && __is_class(U);
template <class T>
concept Less = Two<T, less> && sizeof(T) > 2;
}  // namespace lib
namespace other {
struct less {};
}
struct less {};

template <class T>
    requires lib::Two<T, other::less>
int a(T);
template <class T>
    requires lib::Less<T>
int a(T);
template <class T>
    requires lib::Two<T, ::less>
int b(T);
template <class T>
    requires lib::Less<T>
int b(T);
template <class T>
    requires lib::Two<T, lib::less>
int c(T);
template <class T>
    requires lib::Less<T>
int c(T);

int x = a(1);  // error
int y = b(1);  // error
int z = c(1);
