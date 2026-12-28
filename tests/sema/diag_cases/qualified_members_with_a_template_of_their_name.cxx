namespace std {
template <class T> struct iterator {};
template <class C> int run(int n, C c) { return c(n); }
template <class T> struct writer;
template <> struct writer<int> {
    // ("C::iterator" is a member of C, not the class template that the namespace has.)
    template <class C> typename C::iterator write(C& c) { return run(1, [&](C::iterator out) { return out + c.n; }); }
    template <class C> C::iterator again(C& c, C::iterator first) { typename C::iterator at = first; return at + c.n; }
};
struct context { using iterator = int; int n; };
}
int all(std::context& c) { return std::writer<int>().write(c) + std::writer<int>().again(c, 2); }
struct iterates : std::iterator {};  // error
