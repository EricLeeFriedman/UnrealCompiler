namespace std {
class type_info {
public:
    const char* name() const { return n; }
    bool before(const type_info& o) const { return n < o.n; }
protected:
    const char* n;
};
}
struct A { virtual void f(); };
const char* name_of_type() { return typeid(A).name(); }
bool order(A* a, A* b) { return typeid(*a).before(typeid(*b)); }
