// "__try" in a coroutine with C++ exceptions, "co_await" inside "decltype", and traits that are only declared.
namespace std {
template <class R, class... A> struct coroutine_traits { struct promise_type { void get_return_object(); }; };
template <> struct coroutine_traits<float>;
}
void undefined_traits();
float gives() { co_return; }  // error
void unevaluated() { decltype(co_await 0) x; }  // error
namespace valid { void f() { decltype(sizeof(0)) n = 0; (void)n; } }
