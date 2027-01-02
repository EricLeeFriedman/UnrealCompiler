void take(char*);
void f() {
    char* a = __func__;
    char* b = __FUNCTION__;
    char* c = __FUNCSIG__;
    wchar_t* d = L__FUNCTION__;
    a = __func__;
    take(__FUNCTION__);
    const char* e = "x";
    char* g = e; // error
}
