// "::new (p) T(a, b)" in a requires-expression where no constructor takes the arguments is false and
// reports nothing (std::construct_at's constraint).
using size_t = decltype(sizeof(0));
inline void* operator new(size_t, void* p) noexcept { return p; }
struct S { S(int, char); S(int); };
template <class T, class... A> concept can_new = requires(void* p, A... a) { ::new (p) T(a...); };
static_assert(can_new<S, int, char>);
static_assert(can_new<S, int>);
static_assert(!can_new<S, int, char, char>);
int main() {}
