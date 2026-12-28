// A function template declared first and defined later is one template: with its arguments written, "f<int>" is that function, for a
// pointer it is given to, for "auto" and for a call, not a set of two that nothing chooses from.
struct Given {};
template <class T> void make(const Given& given);
template <class T> int* make_other(Given& given);
struct Class {
    void (*made)(const Given&);
    int* (*other)(Given&);
};
struct Placeholder : Class {
    static void construct(const Given&);
    static int* construct_other(Given&);
    void bind();
};
template <class T> void make(const Given& given) { T::construct(given); }
template <class T> int* make_other(Given& given) { return T::construct_other(given); }
void Placeholder::bind() {
    made = make<Placeholder>;
    other = &make_other<Placeholder>;
}
void (*initialized)(const Given&) = make<Placeholder>;
auto deduced = make<Placeholder>;
auto (*deduced_again)(const Given&) = &make<Placeholder>;
void (*returned())(const Given&) { return make<Placeholder>; }
void call(const Given& given) { deduced(given); }

// Beside another template of the name, which the type chooses from.
template <class T> void two(T, int);
template <class T> void two(T, char);
template <class T> void two(T, int) {}
void (*with_int)(int, int) = two<int>;
void (*with_char)(int, char) = two<int>;

// A template constrained alike both times, and members defined outside their class.
template <class T> concept Big = sizeof(T) > 1;
template <Big T> void constrained(T);
template <Big T> void constrained(T) {}
void (*of_constrained)(int) = constrained<int>;
struct Members {
    template <class T> static void of_class(T);
    template <class T> void of_object(T);
};
template <class T> void Members::of_class(T) {}
template <class T> void Members::of_object(T) {}
void (*of_class)(int) = Members::of_class<int>;
void (Members::*of_object)(int) = &Members::of_object<int>;
auto of_object_deduced = &Members::of_object<int>;

// A pointer to a function of another type is still none it converts to.
void (*wrong)(int) = make<Placeholder>;  // error
