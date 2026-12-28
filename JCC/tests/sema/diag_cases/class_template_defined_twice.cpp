template <class T> struct A {};
template <class U> struct A {};  // error
template <class T> struct B;
template <class T> struct B {};
template <class T> struct B;
namespace N {
template <class T> struct A {};
}
template <class T> struct A<T*> {};
