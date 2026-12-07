// The forced include of the precompiled-header test (pch_test.cmake).
#pragma pack(push, 4)
struct __declspec(dllexport) Exported {
    int value;
    int get() const { return value * 2; }
};
template <typename T> struct Box {
    T item;
    T take() const { return item; }
};
inline int twice(int x) { return x * 2; }
struct Forward;
#pragma pack(pop)
