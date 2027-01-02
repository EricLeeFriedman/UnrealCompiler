// A range-based for in an instance's body that copies each element of a class whose copy is deleted.
struct M { M() = default; M(M&&) = default; M(const M&) = delete; };
M a[2];
struct It { M* p; M& operator*() const; It& operator++(); bool operator!=(It) const; };
struct R { It begin(); It end(); };
R r;
template <class T> void run() {
    for (M p : a) {} // error
    for (auto p : r) {} // error
    for (auto& p : a) {}
    for (const auto& p : r) {}
    for (auto&& p : r) {}
}
void use() { run<int>(); }
