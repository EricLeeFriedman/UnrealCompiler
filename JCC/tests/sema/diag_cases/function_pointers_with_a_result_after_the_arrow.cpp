auto (*none)(int) -> int = nullptr;
auto (*zero)() noexcept -> long long = 0;
auto (*told)(int) = nullptr; // error
void f() { auto (*local)(int (*)(int)) -> int (*)() = nullptr; }
