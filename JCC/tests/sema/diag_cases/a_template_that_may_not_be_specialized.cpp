// "[[clang::no_specializations]]" on a class or variable template: no specialization of it, explicit or partial.
namespace lib {
template<class T> struct [[clang::no_specializations]] Trait {};
template<class T> [[_Clang::__no_specializations__("not yours")]] constexpr bool is = false;
template<class T> struct Open {};
}
struct S {};
template<> struct lib::Trait<S> {};            // error
template<class T> struct lib::Trait<T*> {};    // error
template<> constexpr bool lib::is<S> = true;   // error
template<> struct lib::Open<S> {};
lib::Trait<int> used;
bool b = lib::is<int>;
