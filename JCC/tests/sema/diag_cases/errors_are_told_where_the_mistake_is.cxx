// flags: --messages
// says: errors_are_told_where_the_mistake_is.cxx(12,
// says: errors_are_told_where_the_mistake_is.cxx(15,
// says: errors_are_told_where_the_mistake_is.cxx(19,
// says: errors_are_told_where_the_mistake_is.cxx(22,
// What a message says of a line is merged with clang-cl's of the same line: a missing ';' is told at the end of what it
// follows, also where a macro writes that, and what initializes a variable wrongly at the variable.
struct A {};
struct B { B(int); };
#define TWICE(x) ((x) + (x))
int first(int a) {
    return TWICE(a)  // error
}
int second(int a) {
    int b = TWICE(a)  // error
    return b;
}
void third(A a) {
    B b =
        a  // error
        ;
    int c =
        A();  // error
}
