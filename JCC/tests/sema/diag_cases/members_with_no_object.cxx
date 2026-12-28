// A member named where there is no object, a name a class does not have in "sizeof", and a static array of unknown length.
struct Stats {
    int Health;
    static int Count;
    int Array[4];
};
struct Derived : Stats {
    int get() const { return Stats::Health; }
    int set() { return this->Stats::Health + Health; }
};
struct Other {
    int get() const { return Stats::Health; }  // error
    int count() const { return Stats::Count; }
};
int free_one() { return Stats::Health; }  // error
int free_count() { return Stats::Count; }
int Stats::* pointer = &Stats::Health;
int size = sizeof(Stats::Health);
void locals(Stats s, const Stats* p, int n) {
    int a = sizeof(s.Gone);  // error
    int b = sizeof s.Gone;   // error
    int c = alignof(p->Gone);  // error
    int d = sizeof(s.Array) + sizeof(p->Health) + sizeof(Stats::Array);
    int Stats::* member = &Stats::Health;
    int runtime[n];  // plain-data-ok: a variable-length array, which clang takes
    static int fixed[4];
    static int length[n];  // error
    (void)a; (void)b; (void)c; (void)d; (void)member; (void)runtime; (void)fixed; (void)length;
}
