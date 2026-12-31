// A specialization declared in a header, used and only then defined, however many declarations stand between.
struct Physics {
    template <class T> static int sweep(T);
};
template <> int Physics::sweep(int);
template <class T> int free_one(T);
template <> int free_one(int);
template <class T> struct Holder { static int get(); };
template <> int Holder<int>::get();
#define E8(x) x x x x x x x x
#define E4096(x) E8(E8(E8(E8(x))))
E8(E4096(typedef int Again;))
int use() { return Physics::sweep(1) + free_one(1) + Holder<int>::get(); }
template <> int Physics::sweep(int) { return 1; }
template <> int free_one(int) { return 2; }
template <> int Holder<int>::get() { return 3; }
