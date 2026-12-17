// "this" in a function that is not a member.
struct S {
    int v;
    int get() const { return this->v; }
    static int count() { return 0; }
};

int free_this() {
    S* p = this; // error
    return 0;
}

int S_ok(S* s) { return s->get(); }
