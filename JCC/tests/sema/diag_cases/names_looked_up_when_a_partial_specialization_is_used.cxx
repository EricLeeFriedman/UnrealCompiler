// A function named only in a partial specialization's arguments, called with something of the template's parameters: found
// by the types of the arguments when the template is used, or the specialization is not chosen.
template <class T> T&& value();
template <class T, class Enable = void> struct HasTag { static constexpr bool yes = false; };
template <class T> struct HasTag<T, decltype(tag_invoke(value<const T*>()), void())> { static constexpr bool yes = true; };
namespace tagged {
struct S {};
int tag_invoke(const S*);
}
static_assert(HasTag<tagged::S>::yes && !HasTag<int>::yes);

namespace first { void f(int*); }
namespace second { void f(char*); }
template <class T> void both(T* p) {
    using first::f;
    using second::f;
    f(p);
}
void use(int* p, char* q) {
    both(p);
    both(q);
    using first::f;
    using second::f;
    f(p);
    f(q);
    f(1.5);  // error
}
