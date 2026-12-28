// clang's _Nonnull and _Nullable go after the "*", or beside a name of a pointer type.
struct X {};
typedef int* P;
int* _Nonnull a(int* _Nullable p, const char* const _Null_unspecified q);
_Nullable P b;
int* _Nullable c[2];
_Nullable int* d; // error
_Nonnull int (*e)(int); // error
const int _Nonnull* f; // error
_Nonnull int X::*g; // error
