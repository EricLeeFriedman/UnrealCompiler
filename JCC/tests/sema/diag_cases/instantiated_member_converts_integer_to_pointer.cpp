// An error in a member of a class template shows when the member is used with arguments that cause it.
template <typename T>
struct Holder {
    void set(T& t) {
        t = 1; // error
    }
    void never_called(T& t) {
        t = 1;
    }
};

int use(Holder<int*> h, int* p) {
    h.set(p);
    return 0;
}

int fine(Holder<int> h, int i) {
    h.set(i);
    return 0;
}
