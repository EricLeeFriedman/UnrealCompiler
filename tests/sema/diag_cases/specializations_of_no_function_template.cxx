namespace wrong_param { template<class T> void f(T); template<> void f<int>(long); } // error
namespace wrong_param2 { template<class T> void f(T); template<> void f(int, int); } // error
namespace wrong_result { template<class T> T f(); template<> long f<int>(); } // error
namespace wrong_ptr { template<class T> void f(T*); template<> void f(int); } // error
namespace ok_plain { template<class T> void f(T); template<> void f<int>(int) {} template<> void f(char) {} }
namespace ok_const_param { template<class T> void f(T); template<> void f<int>(const int) {} }
namespace ok_array { template<class T> void f(T*); template<> void f<int>(int a[3]) {} }
namespace ok_fnparam { template<class T> void f(T); template<> void f(void g(int)) {} }
namespace ok_noexcept { template<class T> void f(T) noexcept; template<> void f<int>(int) noexcept {} }
namespace ok_cc { template<class T> void __stdcall f(T); template<> void __stdcall f<int>(int) {} }
namespace ok_cc2 { template<class T> void __cdecl f(T); template<> void f<int>(int) {} }
namespace ok_auto { template<class T> auto f(T t) { return t; } template<> auto f<int>(int t) { return t; } }
namespace ok_decltype { template<class T> auto f(T t) -> decltype(t + 1) { return t; } template<> auto f<int>(int t) -> int { return t; } }
namespace ok_trait { template<class T> struct R { using type = T; }; template<class T> typename R<T>::type f(T); template<> int f<int>(int) { return 0; } }
namespace ok_enable { template<bool, class T = void> struct E {}; template<class T> struct E<true, T> { using type = T; }; template<class T> typename E<sizeof(T) == 4, T>::type f(T); template<> int f<int>(int) { return 0; } }
namespace ok_nttp { template<int N> void f(int (&)[N]); template<> void f<3>(int (&)[3]) {} }
namespace ok_pack { template<class... T> void f(T...); template<> void f<int, char>(int, char) {} template<> void f() {} }
namespace ok_default { template<class T, class U = int> void f(T); template<> void f<char>(char) {} }
namespace ok_nondeduced { template<class T> struct I { using t = T; }; template<class T> void f(typename I<T>::t); template<> void f<int>(int) {} }
namespace ok_two { template<class T> void f(T); template<class T> void f(T*); template<> void f(int*) {} template<> void f(long) {} }
namespace ok_ref { template<class T> void f(const T&); template<> void f<int>(const int&) {} template<class T> void g(T&&); template<> void g<int&>(int&) {} }
namespace ok_enum { enum class C { a }; template<class T> const char* n(); template<> const char* n<C>() { return ""; } }
namespace ok_ns { namespace a { template<class T> void f(T); inline namespace b { template<class T> void g(T); } template<> void g<int>(int) {} } template<> void ok_ns::a::f<int>(int) {} }
namespace ok_operator { struct S {}; template<class T> bool operator==(S, T); template<> bool operator==<int>(S, int) { return true; } }
namespace ok_from_result { template<class O, class I> O cast_to(I v) { return (O)v; } template<> inline int cast_to(float v) { return (int)v; } template<> inline long long cast_to(double v) { return (long long)v; } }
namespace ok_result_pointer { struct U {}; struct F {}; struct S {}; template<class T> T* kids(const S* s) { return nullptr; } template<> inline U* kids(const S* s) { return nullptr; } template<> inline F* kids(const S* s) { return nullptr; } }
