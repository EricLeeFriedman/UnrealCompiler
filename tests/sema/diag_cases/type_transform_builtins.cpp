template <class T> using NoRef = __remove_cvref(T);
template <class T> using AddPtr = __add_pointer(T);
NoRef<int&> a = 0;
AddPtr<int> p = &a;
__remove_cv(const volatile int) b = 1;
__add_lvalue_reference(int) r = a;
__add_rvalue_reference(int) rr = static_cast<int&&>(b);
__decay(int[3]) d = p;
__make_unsigned(int) u = 3u;
__remove_cvref(const int&) c = 2;
template <class T> __add_rvalue_reference(T) declval();
int f() { return a + b + r + c + (int)u; }
