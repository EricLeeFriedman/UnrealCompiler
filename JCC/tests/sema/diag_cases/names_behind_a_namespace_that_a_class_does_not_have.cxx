// Names asked of an instance of a template that is named behind its namespace, in a template that is instantiated.
namespace lib {
template<class T> struct Alloc { using value_type = T; template<class U> struct again { using other = Alloc<U>; }; };
template<class T> struct Empty {};
template<class T> struct Sized { static constexpr int value = sizeof(T); };
inline namespace v1 { template<class T> struct Newer { using type = T; }; }
}
template<class T> void names() {
    typedef typename lib::Alloc<T>::value_type Value;
    typedef typename lib::Alloc<T>::template again<int>::other Again;
    typedef typename lib::Alloc<T>::pointer Pointer;  // error
    typedef typename lib::Alloc<T>::template rebind<int>::other Rebound;  // error
    using Reference = typename lib::Empty<T>::reference;  // error
    using Newer = typename lib::Newer<T>::type;
    using Old = typename lib::v1::Newer<T>::old;  // error
    int size = lib::Sized<T>::value;
    int none = lib::Sized<T>::size;  // error
}
void use() { names<char>(); }
template<class T> struct Holder { typedef typename lib::Alloc<T>::value_type V; typedef typename lib::Alloc<T>::pointer P; };  // error
Holder<int> holder;
template<class T, class = void> struct Has { static constexpr bool value = false; };
template<class T> struct Has<T, decltype((void)sizeof(typename lib::Alloc<T>::pointer))> { static constexpr bool value = true; };
static_assert(!Has<int>::value);
