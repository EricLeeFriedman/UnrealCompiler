// flags: -Werror -Wimplicit-int-conversion -Wfloat-conversion -Wimplicit-float-conversion
// The value given to "new" goes into the object made, in a template's instance too.
typedef unsigned long long u64; typedef unsigned short u16; typedef unsigned char u8;
void* operator new(u64, void* p) noexcept;
template <class D, class S> void make(void* p, const S* s) { ::new ((void*)p) D(*s); }  // error
void f(void* p, int i, double d, const u16* w) { new (p) char(i); new (p) float(d); new int(d); make<u8, u16>(p, w); new (p) u8(*w); }  // error
void g(void* p, short s) { new (p) int(s); new (p) char(1); new char; new int(); }
