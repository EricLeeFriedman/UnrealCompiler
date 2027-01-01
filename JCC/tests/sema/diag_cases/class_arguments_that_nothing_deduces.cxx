// A class template whose arguments no constructor and no guide deduces, a guide that requires something or is explicit among them.
template <class T, class A>
struct Queue {
    using value_type = T;
    Queue(A);
    Queue(A, T);
    template <class U> requires(sizeof(U) == 1) Queue(U, U, int);
    explicit Queue(T*, T*);
};
template <class C> requires requires { typename C::value_type; }
Queue(C) -> Queue<typename C::value_type, C>;
template <class C, class E> requires requires { typename C::value_type; }
Queue(C, E) -> Queue<typename C::value_type, C>;
struct Container {
    using value_type = int;
};
struct Plain {
    int x;
};
Queue a1(Container{});
Queue a2(Plain{});  // error
Queue a3(Container{}, 1);
Queue a4(Plain{}, 1, 2, 3);  // error
Queue a5;  // error
Queue a6 = Container{};
Queue a7 = Plain{};  // error
Queue a8(a6);
Queue a9 = a6;
template <class T>
struct Guided {
    Guided(...);
};
template <class T>
explicit Guided(T) -> Guided<T>;
Guided b1(1);
Guided b2 = 1;  // error
Guided b3 = b1;
