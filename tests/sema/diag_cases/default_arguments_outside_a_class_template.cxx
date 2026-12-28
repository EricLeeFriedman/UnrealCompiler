template <class T> struct X { void f(int = 1); void g(int); };
template <class T> void X<T>::f(int) {}
void valid(int a[][3], int (*p)[]) { int arr[3] = {}; auto (*q)[3] = &arr; auto x = 1; int b[][2] = {{1, 2}}; }
template <class T> void X<T>::g(int = 17) {} // error
void f1(int a[][]); // error
void f2() { auto a[] = {1, 2, 3}; } // error
void f3() { auto b[2] = {1, 2}; } // error
