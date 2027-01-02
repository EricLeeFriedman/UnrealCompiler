// "static_assert(0 < sizeof(T))" in an instance's body, as std::default_delete has it.
struct I;
struct C { int x; };
template <class T> void release(T* p) { static_assert(0 < sizeof(T), "whole"); (void)p; } // error
void use(I* i, C* c) {
    release<C>(c);
    release<I>(i);
}
