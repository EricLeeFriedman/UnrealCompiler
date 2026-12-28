struct Base {};
struct Other {};
struct Valid final : public virtual Base, virtual private Other {
    Valid() noexcept = default;
    Valid(const Valid&) = delete("no copies");
    void f() const volatile noexcept(true);
    auto g() const -> int;
    auto h() -> auto (*)() -> int;
};
template <class T> struct Guide { Guide(T); };
Guide(int) -> Guide<int>;
void (*pointer)() noexcept;
struct B0 : public private Base {}; // error
struct B1 : virtual virtual Base {}; // error
struct B2 final final {}; // error
struct B3 { void f() = delete(); }; // error
struct B4 { void f() = delete(1); }; // error
struct B5 { B5() noexcept throw(); }; // error
void f0() noexcept noexcept; // error
auto f1() -> int -> int; // error
int f2() -> int; // error
int* f3() { return new int[]; } // error
int* f4() { return new int[]{1, 2}; }
