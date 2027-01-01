// A range-based for finds "begin" and "end" by argument-dependent lookup only, and "m = {x}" of a class with no operator= of
// its own makes a temporary by a constructor, which may be deleted.
namespace std {
template <class E> struct initializer_list { const E *b; unsigned long long n; };
}
namespace NS {
struct Found {};
int *begin(Found);
int *end(Found);
struct NotFound {};
struct Friends {
    friend int *begin(Friends &) { return nullptr; }
    friend int *end(Friends &) { return nullptr; }
};
}
struct Global {};
int *begin(Global);
int *end(Global);
int *begin(NS::NotFound);
int *end(NS::NotFound);

void ranges(NS::Found found, NS::Friends friends, Global global) {
    for (int x : found) {}
    for (int x : friends) {}
    for (int x : global) {}
    for (int x : NS::NotFound()) {} // error
}

struct ListDeleted {
    ListDeleted();
    ListDeleted(int, int);
    ListDeleted(const std::initializer_list<float> &) = delete;
};
struct PairDeleted {
    PairDeleted();
    PairDeleted(int, int) = delete;
    PairDeleted(int);
};
struct Aggregate {
    int a, b;
};
void assigns(ListDeleted &l, PairDeleted &p, Aggregate &a, float f) {
    l = {1, 2}; // error
    l = {f}; // error
    p = {1};
    p = {1, 2}; // error
    p = {};
    a = {1, 2};
}
