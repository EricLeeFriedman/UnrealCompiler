#define _CPPUNWIND 1  // (as with /EHsc: "unhandled_exception" is needed)
namespace std {
template <class R, class... A> struct coroutine_traits { using promise_type = typename R::promise_type; };
template <class P = void> struct coroutine_handle { static coroutine_handle from_address(void*) noexcept; operator coroutine_handle<>() const noexcept; static coroutine_handle from_promise(P&); void* address() const noexcept; };
template <> struct coroutine_handle<void> { static coroutine_handle from_address(void*) noexcept; void* address() const noexcept; };
struct suspend_never { bool await_ready() noexcept; void await_suspend(coroutine_handle<>) noexcept; void await_resume() noexcept; };
}
struct Task { struct promise_type { Task get_return_object(); std::suspend_never initial_suspend(); std::suspend_never final_suspend() noexcept; void return_value(int); void unhandled_exception(); }; };
struct Void { struct promise_type { Void get_return_object(); std::suspend_never initial_suspend(); std::suspend_never final_suspend() noexcept; void return_void(); void unhandled_exception(); }; };
struct Gen { struct promise_type { Gen get_return_object(); std::suspend_never initial_suspend(); std::suspend_never final_suspend() noexcept; void return_void(); void unhandled_exception(); std::suspend_never yield_value(int); }; };
struct Awaitable { bool await_ready(); void await_suspend(std::coroutine_handle<>); int await_resume(); };
// A valid one of each kind beside the mistakes.
struct Both { bool await_ready() noexcept; bool await_suspend(std::coroutine_handle<>) noexcept; void await_resume() noexcept; };
struct Handle { bool await_ready() noexcept; std::coroutine_handle<> await_suspend(std::coroutine_handle<>) noexcept; int await_resume() noexcept; };
struct Op { Awaitable operator co_await(); };
Task good() { int a = co_await Awaitable{}; int b = co_await Handle{}; co_await Both{}; int c = co_await Op{}; co_return a + b + c + 'x'; }
Gen good_gen() { co_yield 1; co_yield 'c'; co_return; }
Void good_void() { co_await std::suspend_never{}; co_return; }
struct NoReady { void await_suspend(std::coroutine_handle<>); void await_resume(); };
Void a() { co_await NoReady{}; }  // error
struct N {};
Task b() { co_return N{}; }  // error
Task c() { co_return; }  // error
Void d() { co_return 1; }  // error
Void e() { co_yield 1; }  // error
Gen f() { co_yield N{}; }  // error
Void g() { co_await 1; }  // error
struct Throwing { struct promise_type { Throwing get_return_object(); std::suspend_never initial_suspend(); std::suspend_never final_suspend(); void return_void(); void unhandled_exception(); }; };
Throwing h() { co_return; }  // error
struct Bare { struct promise_type { Bare get_return_object(); std::suspend_never initial_suspend(); std::suspend_never final_suspend() noexcept; void return_void(); }; };
Bare i() { co_return; }  // error
int x = co_await Awaitable{};  // error
// "co_return x;" of a local that can only be moved: taken as an rvalue.
struct Moved { Moved(int); Moved(const Moved&) = delete; Moved(Moved&&); };
struct Taker { struct promise_type { Taker get_return_object(); std::suspend_never initial_suspend(); std::suspend_never final_suspend() noexcept; void return_value(Moved&&); void unhandled_exception(); }; };
Taker j() { Moved m(1); co_return m; }
Taker k(Moved m) { co_return m; }
Taker l(Moved& m) { co_return m; }  // error
// What "final_suspend" gives may have an "await_suspend" that throws where it gives a handle, as clang has it.
template <class S> struct Last { bool await_ready() noexcept; S await_suspend(std::coroutine_handle<>); void await_resume() noexcept; };
template <class S> struct Ends { struct promise_type { Ends get_return_object(); std::suspend_never initial_suspend(); Last<S> final_suspend() noexcept; void return_void(); void unhandled_exception(); }; };
Ends<std::coroutine_handle<>> m() { co_return; }
Ends<void> n() { co_return; }  // error
