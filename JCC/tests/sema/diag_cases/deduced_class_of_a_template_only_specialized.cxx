// "F f = g;" of a template with no definition of its own: its written guides say the class, not the constructors of its
// specializations, and a specialization defines it.
template <class F> struct Call;
template <class R, class... A> struct Call<R(A...)> { Call(R (*)(A...)); template <class G> Call(G); };
template <class R, class... A> Call(R (*)(A...)) -> Call<R(A...)>;
int add(int, char);
Call c1 = add;
Call c2(&add);
static const Call c3{add};
struct Holder { static inline Call in = add; };
static_assert(__is_same(decltype(c1), Call<int(int, char)>));

template <class T> struct Own;
template <class T> struct Own<T*> { Own(T*); };
template <> struct Own<int> { Own(int); };
template <class T> Own(T) -> Own<T>;
extern int* pointer;
Own o1 = pointer;
Own o2 = 3;
static_assert(__is_same(decltype(o1), Own<int*>) && __is_same(decltype(o2), Own<int>));
void local() {
    Own o = pointer;
    static_assert(__is_same(decltype(o), Own<int*>));
}
Own o3 = 3L;  // error: a variable or field has the type of a class that is never defined
