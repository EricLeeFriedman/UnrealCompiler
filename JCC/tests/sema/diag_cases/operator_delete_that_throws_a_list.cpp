// predefines: #define _MSVC_LANG 201402L
// A deallocation function is noexcept unless it says otherwise, as "throw(int)" does.
void operator delete(void*, double) throw(int);
void operator delete(void*, float);
void operator delete(void*, char) throw();
static_assert(!noexcept(operator delete(0, 0.)), "");
static_assert(noexcept(operator delete(0, 0.f)), "");
static_assert(noexcept(operator delete(0, 'a')), "");
