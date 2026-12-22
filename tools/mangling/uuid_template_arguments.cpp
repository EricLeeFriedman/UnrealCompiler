// The names of templates given the GUID of a class as an argument ("&__uuidof(C)", or "__uuidof(C)"
// for a reference), the way a COM-heavy Windows program writes them.
#include <guiddef.h>

struct __declspec(uuid("{12345678-9ABC-DEF0-1234-56789ABCDEF0}")) IFirst {};
struct __declspec(uuid("{AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEEEEEE}")) ISecond {};

template <const _GUID* Id> struct ByPointer { int f() { return 1; } };
template <const _GUID& Id> struct ByReference { int f() { return 2; } };
template <const _GUID* Id> int free_by_pointer() { return 3; }

int use_pointer() { ByPointer<&__uuidof(IFirst)> a; ByPointer<&__uuidof(ISecond)> b; return a.f() + b.f(); }
int use_reference() { ByReference<__uuidof(IFirst)> a; return a.f(); }
int use_function() { return free_by_pointer<&__uuidof(ISecond)>(); }
