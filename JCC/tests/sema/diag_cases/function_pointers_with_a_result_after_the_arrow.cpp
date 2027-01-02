auto (*none)(int) -> int = nullptr;
auto (*zero)() noexcept -> long long = 0;
auto (*told)(int) = nullptr; // error
void f() { auto (*local)(int (*)(int)) -> int (*)() = nullptr; }
struct Members { auto (*m)(int) -> void; auto (&r)() -> int; auto (*a[2])() -> void; auto (Members::*p)(int) -> int; auto (*i)() -> int = nullptr; };
