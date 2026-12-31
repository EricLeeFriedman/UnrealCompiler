// A delegating constructor uses the destructor, and a data member is named by a name alone.
struct Kept {
    ~Kept() = delete;
    Kept();
    Kept(int) : Kept() {}    // error
};
template <typename T> struct Holder {
    Holder(void*) {}
    T Holder<T>{};    // error
};
template <typename T> struct Box { T value{}; };
struct Uses { Box<int> box; };
