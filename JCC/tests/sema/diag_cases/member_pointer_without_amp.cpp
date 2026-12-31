// A member that is not static needs an object, and only "&S::f" is a pointer to a member function.
struct Widget {
    int size;
    static int count;
    void show();
    static void reset();

    static constexpr int first = 1;
    static constexpr int second = first + 1;
    static constexpr int third = size;  // error
    static constexpr unsigned long long bytes = sizeof(size);

    void use();
};
int Widget::count = size;  // error

template <class F> void bind(F);
template <class O, class F> void bind_to(O*, F);

void Widget::use() {
    bind(&Widget::show);
    bind(Widget::reset);
    bind(&Widget::reset);
    bind_to(this, &Widget::show);
    Widget::show();
    Widget::reset();
    (Widget::show)();
    int n = sizeof(&Widget::show);
    bind(Widget::show);           // error
    bind_to(this, Widget::show);  // error
}

void outside(Widget* w) {
    bind(Widget::show);      // error
    bind_to(w, Widget::show);  // error
    bind_to(w, &Widget::show);
}

struct Outer {
    void tick();
    void tick(int);
    static void stat();
    struct Inner {
        Outer* outer;
        void go() {
            stat();
            outer->tick();
            auto p = static_cast<void (Outer::*)()>(&Outer::tick);
            tick();  // error
        }
    };
};
