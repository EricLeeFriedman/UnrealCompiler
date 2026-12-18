// A trailing comma in a type trait's arguments.
unsigned long f() {
    return __array_extent(int, ); // error
}
bool g = __is_same(int, int);
