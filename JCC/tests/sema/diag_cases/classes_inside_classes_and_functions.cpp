// A static_assert between a class's members asks about that class's own, whatever the classes around it have by the same name.
template <class T>
struct Size {
    static constexpr int value = sizeof(T);
};
struct Around {
    struct Inner {
        int* p;
        static_assert(sizeof(decltype(p)) == 8);
        static_assert(__is_same(decltype(p), int*));
        static_assert(Size<decltype(p)>::value == 8);
        static_assert(Size<decltype(p)>::value == 1);  // error
    };
    char p;
};
struct Before {
    char p;
    struct Inner {
        static_assert(Size<decltype(p)>::value == 1);
    };
};
struct Base {
    int* p;
};
struct Derived {
    struct Inner : Base {
        static_assert(Size<decltype(p)>::value == 8);
    };
    char p;
};
template <class T>
struct Template {
    struct Inner {
        T* p;
        static_assert(Size<decltype(p)>::value == 8);
    };
    char p;
    Inner inner;
};
Template<int> instance;

// A class defined with a variable in a function is another than the class template of its name outside.
template <class T>
struct Dispatcher;
template <class F>
void with_a_template(const F&) {
    struct Dispatcher {
        void operator()(int*) {}
    } dispatch;
    dispatch(nullptr);
}
void in_a_function() {
    struct Dispatcher {
    } dispatch;
    struct Dispatcher other = dispatch;
    (void)other;
    with_a_template(1);
}
struct Dispatcher* pointer;  // error
