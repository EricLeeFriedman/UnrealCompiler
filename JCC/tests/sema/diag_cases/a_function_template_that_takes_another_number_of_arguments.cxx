// flags: --messages
// Too few arguments or too many is why a function template is not taken, whatever its template arguments would be.
template <class T> void two(T, T);  // considered
template <class T> void def(T, int = 0, int = 0);  // considered
void g() {
    two(1);  // error
    def(1, 2, 3, 4);  // error
}
