// Coroutine statements in functions that cannot be coroutines, with the valid ones beside them.
namespace std {
template <class R, class... A> struct coroutine_traits { using promise_type = typename R::promise_type; };  // error
template <class P = void> struct coroutine_handle { static coroutine_handle from_address(void*) noexcept; operator coroutine_handle<>() const noexcept; };
template <> struct coroutine_handle<void> { static coroutine_handle from_address(void*) noexcept; };
}
struct SA { bool await_ready() noexcept; void await_suspend(std::coroutine_handle<>) noexcept; void await_resume() noexcept; };
struct G { struct promise_type { G get_return_object(); SA initial_suspend(); SA final_suspend() noexcept; void return_void(); void unhandled_exception(); }; };
struct V {};
template <> struct std::coroutine_traits<float> { struct promise_type { float get_return_object(); SA initial_suspend(); SA final_suspend() noexcept; void return_void(); void unhandled_exception(); }; };
G plain() { co_return; }
G awaits() { co_await SA{}; auto l = [] { return 1; }; l(); }
float specialized() { co_return; }
struct M { G run() { co_await SA{}; } static G make() { co_return; } };
G uses_in_declaration() { auto x = (co_await SA{}, 1); (void)x; }
int main() { co_return; }  // error
int gives_int() { co_return; }  // error
struct S {
    S() { co_await SA{}; }  // error
    ~S() { co_await SA{}; }  // error
    int member() { co_await SA{}; }  // error
};
constexpr G made_constant() { co_return; }  // error
auto deduced() { co_return; }  // error
G takes_any(int, ...) { co_return; }  // error
G returns_too(bool b) {
    if (b) return G{};  // error
    co_return;
}
G in_a_handler() {
    try {
    } catch (...) {
        co_await SA{};  // error
    }
    co_return;
}
G not_evaluated() {
    int x = sizeof(co_await SA{});  // error
    co_return;
}
