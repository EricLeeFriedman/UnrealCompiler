// flags: -Wunqualified-std-cast-call
namespace std {
template <class T> T&& move(T& t) { return static_cast<T&&>(t); }
template <class T> T&& forward(T& t) { return static_cast<T&&>(t); }
struct Own {};
}
namespace mine {
template <class T> T&& move(T& t) { return static_cast<T&&>(t); }
void near(int x) { int&& a = move(x); }
}
void qualified(int x) { int&& a = std::move(x); int&& b = std::forward<int>(x); }
void by_type() { std::Own o; std::Own&& a = move(o); }  // error
struct Has { int move(int v) { return v; } int use(int v) { return move(v); } };
void by_using(int x) {
    using std::move;
    int&& a = move(x);  // error
}
using namespace std;
void by_directive(int x) {
    int&& a = move(x);           // error
    int&& b = forward<int>(x);   // error
}
