// flags: -Wmove -Wreturn-stack-address -Wself-assign -Wparentheses
namespace std { template<class T> struct remove_ref { using type = T; }; template<class T> struct remove_ref<T&> { using type = T; };
template<class T> typename remove_ref<T>::type&& move(T&& t) { return static_cast<typename remove_ref<T>::type&&>(t); } }
struct S { S(); S(const S&); S(S&&); };
void f(int x, S outer) {
    auto a = [&] { S z = std::move(S()); };  // error
    auto b = [&]() -> int& { int y = 0; return y; };  // error
    auto c = [] { int y = 0; return &y; };  // error
    auto d = [] { S l; return std::move(l); };  // error
    auto e = [](S p) { return std::move(p); };  // error
    auto g = [&] { x = x; };  // error
    auto h = [&] { if (x = 1) return; };  // error
    auto n = [] { auto inner = [] { S l; return std::move(l); }; return 0; };  // error
    auto k = [&]() -> int& { return x; };
    auto m = [x]() mutable -> int& { return x; };
    auto o = [=] { return &x; };
    auto q = [n = 1]() mutable -> int& { return n; };
    auto r = [outer]() mutable { return std::move(outer); };
    auto t = [&] { return std::move(outer); };
    auto u = [] { static int y; return &y; };
}
