// The name of one of the compiler's own functions, declared in a namespace: another function.
namespace N { void __builtin_va_end(int); }
extern "C" void __builtin_va_end(__builtin_va_list);  // error
