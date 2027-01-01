struct V {
    using value_type = int;
    struct In { static const int k = 1; };
    enum E { e };
    static const int count = 2;
    typedef char tag;
};
namespace n { struct W { typedef int type; }; }
V vec;
template<class A, class B> constexpr bool same = false;
template<class T> struct Number {};
template<int N> struct Count {};
template<class... T> struct Types {};
template<class T, T v> struct Value {};

int a = V::value_type;                    // error
int b = decltype(vec)::value_type;        // error
int c = decltype(vec)::value_type + 1;    // error
int d = V::E;                             // error
int e1 = n::W::type;                      // error
void f() { int x = decltype(vec)::value_type; }  // error

bool g = same<int, 5>;                    // error
template<class T> void h() { bool x = same<T, 5>; }  // error
template<class T> void i() { Number<5> x = {}; }          // error
template<class T> struct S { static const bool x = same<T, true>; };  // error
template<class T> void j() { Types<T, 'a'> x = {}; }      // error

V::value_type k = 1;
int l = V::value_type(2);
int m = V::value_type{3};
int o = sizeof(V::value_type);
int p = (V::value_type)4;
int q = V::In::k + V::count + V::e + decltype(vec)::count;
int r = static_cast<decltype(vec)::value_type>(5);
decltype(vec)::value_type s = V::E::e;
n::W::type t = sizeof(n::W::type);
Number<decltype(vec)::value_type> u;
Count<5> v;
Count<'a'> w;
Value<int, 5> x;
template<class T> void y() { Count<5> a = {}; Value<int, 5> c = {}; int d = sizeof(typename T::value_type); }
template<class T> int z() { return T::count + T::e; }
int use() { y<V>(); return z<V>() + V::tag(1); }
