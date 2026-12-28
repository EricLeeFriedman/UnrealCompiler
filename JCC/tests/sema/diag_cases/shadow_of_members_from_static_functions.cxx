// flags: -Wshadow
struct Outer {
    int slot;
    static int shared;
    struct Inner { static void of_no_object(); void of_an_object(); };
};
void Outer::Inner::of_no_object() { int slot = 1; (void)slot; }
void Outer::Inner::of_an_object() { int slot = 1; (void)slot; }  // error
void statics() { struct L { int q; static void z() { int q = 1; (void)q; } }; }
void shared_is_hidden_all_the_same() { struct L { static int s; static void z() { int s = 1; (void)s; } }; }  // error
