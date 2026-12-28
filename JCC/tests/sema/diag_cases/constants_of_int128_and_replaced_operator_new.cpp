// Numbers of 128 bits in constants, and std::allocator's functions where the program has an operator new of its own: valid code.
constexpr __int128 least = static_cast<__int128>(1) << 127;
constexpr __int128 high = static_cast<__int128>(1) << 126;
constexpr __int128 negated = -(static_cast<__int128>(1) << 126);
constexpr __int128 doubled = static_cast<__int128>(0x7fffffffffffffff) * 2;
constexpr __int128 past = static_cast<__int128>(0x7fffffffffffffff) + 1;
constexpr __int128 positive = -static_cast<__int128>(-0x7fffffffffffffff - 1);
constexpr unsigned __int128 most = static_cast<unsigned __int128>(0) - 1;
static_assert(static_cast<__int128>(1) << 40 >> 38 == 4);
static_assert(static_cast<__int128>(-8) / 2 == -4 && -static_cast<__int128>(3) < 0 && ~static_cast<__int128>(3) == -4);
template <class T, int Digits> struct Least { static constexpr const T value = T(T(1) << Digits); };
template <class T> struct Limits {
    static constexpr const T least = Least<T, 127>::value;
    static constexpr const T most = T(T(~0) ^ least);
};
__int128 use() { return Limits<__int128>::least + Limits<__int128>::most; }
static_assert(static_cast<__int128>(1) == 2);  // error
constexpr int shifted = 1 << 40;               // error

namespace std {
using size_t = decltype(sizeof(0));
template <class T> struct allocator {
    constexpr T* allocate(size_t n) { return static_cast<T*>(::operator new(n * sizeof(T))); }
    constexpr void deallocate(T* p, size_t) { ::operator delete(p); }
};
}  // namespace std
int news;
void* take(std::size_t n);
void* operator new(std::size_t n) {
    ++news;
    return take(n);
}
constexpr bool allocates() {
    std::allocator<int> a;
    int* p = a.allocate(3);
    a.deallocate(p, 3);
    return true;
}
static_assert(allocates());
