// A name of several functions, or of a function template, deduces no template parameter, [temp.deduct.call]/6.
void several(int);
void several(bool);
template <class T> void tmpl(T) {}

template <class T> void one(T);
template <class... T> void many(T...);
template <class... T> void many_refs(int, T&&...);
template <class T> void of_pointer(void (*)(T));
template <class T> void with_value(T, void (*)(T));
template <class... T> struct Held {};
template <class... T> void as_held(Held<T...>, T...);
template <class T = void (*)(int)> void with_default(T);
void variadic(int, ...);

struct Made {
    template <class T> Made(T);
};
struct MadeOfMany {
    template <class... T> MadeOfMany(T...);
};
struct MadeOfPointer {
    template <class T> MadeOfPointer(T);
    MadeOfPointer(void (*)(int));
};

void calls() {
    one(tmpl);               // error
    one(&tmpl);              // error
    many(several);           // error
    many(1, tmpl);           // error
    many_refs(1, several);   // error
    of_pointer(tmpl);        // error
    variadic(1, tmpl);       // error
    one(tmpl<int>);
    one(&tmpl<int>);
    many(tmpl<int>, tmpl<char>, 1);
    with_value(1, tmpl);
    with_value(true, several);
    as_held(Held<void (*)(int)>(), tmpl);
    as_held(Held<int, void (*)(bool)>(), 1, several);
    many<void (*)(int)>(several);
    many<void (*)(int)>(tmpl, 1);
    with_default(tmpl);
}

void lambdas() {
    auto any = [](auto) {};
    auto all = [](auto&&...) {};
    auto form = [](auto (*)(int)) {};
    any(several);            // error
    any(&tmpl);              // error
    all(1, several);         // error
    all(tmpl);               // error
    any(tmpl<int>);
    all(1, tmpl<int>);
    form(several);
}

void objects() {
    Made a(several);         // error
    Made b(&tmpl);           // error
    Made c = several;        // error
    Made d{tmpl};            // error
    MadeOfMany e(1, tmpl);   // error
    Made f(tmpl<int>);
    Made g = &tmpl<char>;
    MadeOfPointer h(several);
    MadeOfPointer i = tmpl;
    MadeOfPointer j{tmpl};
}

// The one pack twice: each argument past the other parameters gives both an element.
template <class... T> void twice(T..., int, T...);
template <class... T> void twice_held(Held<T...>, T..., int, T...);
void packs() {
    twice(0, 0, 0);          // error
    twice(0);
    twice<int>(0, 1, 2);
    twice_held(Held<int>(), 0, 1, 2);
}

// A parameter that is void makes a requires-expression false, in a pack too.
template <class... T> requires (requires (T x) { true; } && ...) void leading();
template <class... T> void trailing() requires (requires (T x) { x; } && ...);
void clauses() {
    leading<int, void>();    // error
    trailing<void>();        // error
    leading<int, char>();
    trailing<>();
}
