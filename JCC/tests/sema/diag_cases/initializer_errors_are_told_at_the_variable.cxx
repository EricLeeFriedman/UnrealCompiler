// flags: --messages
// says: initializer_errors_are_told_at_the_variable.cxx(8,
// says: initializer_errors_are_told_at_the_variable.cxx(11,
// What initializes a variable wrongly on a line of its own is told at the variable, as clang-cl tells it.
struct A {};
struct B { B(int); };
void third(A a) {
    B b =
        a  // error
        ;
    int c =
        A();  // error
}
