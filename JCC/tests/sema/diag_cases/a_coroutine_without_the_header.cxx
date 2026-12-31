// "co_return" and "co_await" with no std::coroutine_traits declared. A template that is never made says nothing.
template <class T> void never_made(T t) { co_await t; }
int co_other(int co_value) { return co_value; }
void returns() { co_return; }  // error
void lambda() {
    auto l = [] { co_return; };  // error
}
struct S { void member() { co_yield 1; } };  // error
