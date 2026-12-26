// What a constexpr function template gives is a constant, which narrows to no type that holds it; what another function gives is none.
template <class T> constexpr unsigned long long size_of() { return sizeof(T); }
template <class T> unsigned long long size_when_run() { return sizeof(T); }
template <class T> consteval unsigned long long size_now(T) { return sizeof(T); }
template <class T> constexpr unsigned long long declared_first();
template <class T> constexpr unsigned long long declared_first() { return 3; }
struct Holder {
    template <class T> static constexpr unsigned long long size() { return sizeof(T); }
    unsigned short member{size_of<int>()};
};
struct Params {
    const char* name;
    unsigned short size;
    unsigned char align;
};
const Params a = {"a", size_of<int>(), alignof(int)};
const Params b = {"b", size_when_run<int>(), 1};  // error
const Params c = {"c", size_now(1), 1};
const Params d = {"d", declared_first<int>(), 1};
const Params e = {"e", Holder::size<int>(), 1};
const Params f = {"f", __builtin_strlen("abc"), 1};
const unsigned short g{size_of<int>()};
void take(Params);
unsigned short run() {
    const Params inside = {"i", size_of<char>(), 1};
    unsigned short list[] = {size_of<int>(), size_when_run<int>()};  // error
    take({"a", size_of<int>(), 1});
    take({"b", size_when_run<int>(), 1});  // error
    take(inside);
    list[0] = 1;
    return {size_of<int>()};
}
