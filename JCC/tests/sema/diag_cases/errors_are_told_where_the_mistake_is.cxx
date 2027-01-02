// flags: --messages
// says: errors_are_told_where_the_mistake_is.cxx(8,
// says: errors_are_told_where_the_mistake_is.cxx(11,
// What a message says of a line is merged with clang-cl's of the same line: a ';' missing after what a macro writes
// is told at the end of that, as one missing after anything else.
#define TWICE(x) ((x) + (x))
int first(int a) {
    return TWICE(a)  // error
}
int second(int a) {
    int b = TWICE(a)  // error
    return b;
}
