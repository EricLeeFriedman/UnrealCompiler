// What a call inside sizeof is given has the members it names, as GET_MEMBER_NAME_CHECKED asks.
struct S { int A; void F(); static int N; };
struct Name { Name(const char*); };
namespace checked {
template <typename T> bool Junk(const T&);
template <typename R, typename O, typename... As> bool Junk(R(O::*)(As...));
}
#define NAME_OF(C, M) (Name(((void)sizeof(checked::Junk(((C*)0)->M)), #M)))
void take(Name);
void f() {
    take(NAME_OF(S, A));
    take(NAME_OF(S, N));
    take(NAME_OF(S, Gone)); // error
    Name n = NAME_OF(S, Also); // error
}
struct T { void g() { take(NAME_OF(S, Lost)); } }; // error
template <class X> void h() { take(NAME_OF(S, Never)); } // error
template <class X> void k() { take(NAME_OF(X, Gone)); }
