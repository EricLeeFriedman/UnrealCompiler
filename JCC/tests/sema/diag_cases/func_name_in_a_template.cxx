struct S { S(char); };
template <typename T>
void f() {
    S s = __func__;
    const char* p = __func__;
}
void g() {
    S s = __func__; // error
}
