// A template parameter written as a function type takes the function's address, as one written
// as a pointer to a function does, and its name is called inside the template.
template <typename T> void note(const T&) {}

template <typename T, void act(const T&)> struct Holder {
    template <typename U> void add(const U& u) { act(u); }
};

void plain(const int&) {}
template <void act(const int&)> struct Direct {
    void run() { act(1); (*act)(2); }
};

int main() {
    Holder<int, note<int> > h = {};
    h.add<int>(42);
    Direct<plain> d = {};
    d.run();
}
