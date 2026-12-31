// "for (T& x : list)" where the iterator gives a const element.
struct It {
    const int* p;
    const int& operator*() const;
    It& operator++();
    bool operator!=(const It&) const;
};
struct W {
    It begin() const;
    It end() const;
};
void f(W w) {
    for (int& x : w) {}  // error
    for (const int& x : w) {}
    for (int x : w) {}
    for (auto& x : w) {}
    for (auto&& x : w) {}
}
