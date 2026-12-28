struct A {};
bool a1 = __is_assignable(A);  // error
bool a2 = __is_same(A);  // error
bool a3 = __is_class(A, A);  // error
bool a4 = __is_base_of(A, A, A);  // error
void a5() { (void)__is_enum(A, A); }  // error
template <class T> bool a6 = __is_same(T);  // error
template <class... T> void b1() { (void)__is_same(T...); (void)__is_constructible(T...); (void)__is_constructible(A, T...); }
decltype(__is_same(A, A)) b2;
template <bool> struct Y {};
Y<__is_same(int, int)> b3;
Y<__is_constructible(A)> b4;
Y<__is_empty(A, A)> b5;  // error
