// Each of these was reported, and clang accepts it.
int (&&arr4)[] = (int[])(42);
template<bool B> requires B class C;
template<typename> class S1 { template<bool B> requires B friend class ::C; };
namespace N { void i(int); void k() { void i(int = 1); using N::i; i(0); } }
void i(int);
void j() { void i(int = 1); using ::i; i(0); }
class __attribute__((unavailable)) U { public: void m(int) __attribute__((unavailable)); };
class T { public: void m(int) __attribute__((unavailable)); int n(T* p); } __attribute__((unavailable));
int T::n(T* p) { p->m(1); return 0; }
thread_local thread_local int t1 = 0;
__thread __thread int t2;
