// An inline (or constexpr) static data member is a definition: its class must be complete. A plain one may be incomplete.
struct X {
    static struct A a;
    static inline struct B b; // error
    static inline struct C c = {}; // error
};
