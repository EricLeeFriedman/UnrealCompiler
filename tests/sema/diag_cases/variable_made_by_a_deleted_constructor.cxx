// A variable made by a constructor declared "= delete" is an error.
struct S {
    S() = default;
    S(int) = delete;
    S(const char*) {}
    S(const S&) = default;
};
struct Move {
    Move() = default;
    Move(const Move&) = delete;
    Move(Move&&) = delete;
};
S fine1;
S fine2("text");
S fine3(fine1);
Move fine4;
Move fine5(Move());  // (made in place, as C++17 has it)
void f() {
    S bad2(2);       // error
    S ok("a");
}
