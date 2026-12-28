// The width of a bit-field takes in an assignment after ":" of "c ? a : b": to a const variable, an error (as in an array's bound and an enumerator).
const int b = 0;
struct T {
    int x : true ? 8 : b = 42;  // error
};
struct U {
    int x : (b = 42);  // error
};
int bounds[(b = 42, 3)];  // error
struct V {
    int x : true ? 8 : 4 = 42;  // error
};
