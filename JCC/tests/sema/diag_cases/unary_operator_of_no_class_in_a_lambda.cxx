struct E {};
struct D { int operator*(); operator bool(); };
namespace N { struct F {}; int operator*(F); }
void f(E e, const E* p, D d, N::F f) {
    auto a = [&] { (void)*e; }; // error
    auto b = [&] { (void)**p; }; // error
    auto c = [] (E x) { (void)!x; }; // error
    auto g = [&] { (void)*d; (void)!d; (void)*f; };
    using N::operator*;
    auto h = [&] { (void)*f; };
}
