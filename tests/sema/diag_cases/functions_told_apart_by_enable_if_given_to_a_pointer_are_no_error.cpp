// Function templates of one type that only the attribute "enable_if" tells apart are two templates, and the address of an instance is of the
// one whose condition holds: no error, nor that the second is a definition of the first again.
template <typename T> T templated(T m) __attribute__((enable_if(true, ""))) { return T(); }
template <typename T> T templated(T m) __attribute__((enable_if(false, ""))) { return T(); }
int (*from_name)(int) = templated<int>;
int (*from_address)(int) = &templated<int>;
void assigned() {
    int (*a)(int) = templated<int>;
    a = templated<int>;
    a = &templated<int>;
}
template <typename T> T twice(T m) { return m; }
template <typename T> T twice(T m) { return m; } // error
template <typename T> T other(T m) { return m; }
int (*wrong)(int*) = other<int>; // error
