// "." on a pointer inside a lambda is told as it is outside one; a generic lambda's body is judged when it is called.
struct V { int x; V* p; };
void f()
{
    auto a = [](V v) { return v.p.x; }; // error
    auto b = [](V v) { v.p.x = 1; }; // error
    auto c = [](V v) { return v.p->x + v.x; };
    auto d = [](V v) { auto e = [&] { return v.x.y; }; }; // error
    auto g = [](auto v) { if constexpr (requires { v.p.x; }) return 1; else return 2; };
    g(V{});
}
