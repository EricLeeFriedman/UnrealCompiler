// A name written in an attribute's argument is not that attribute, and a class template named as a parameter is not that
// parameter: "enable_if(ok(format), ...)", "const deque<T>& deque" beside "const list<T>& list".
constexpr bool ok(const char*) { return true; }
struct Format {
    Format(const char* format) __attribute__((enable_if(ok(format), "no constant"))) {}
};
static void hidden(int weak) __attribute__((enable_if(weak, "zero")));

namespace seq {
template <class T> struct deque {};
template <class T> struct list {};
}
template <class T> struct pile {};
template <class T> struct heap {};
template <class H, class T> typename T::type hash(H h, const seq::deque<T>& deque) { return h; }
template <class H, class T> typename T::type hash(H h, const seq::list<T>& list) { return h; }
template <class H, class T> typename T::type sum(H h, const pile<T>& pile) { return h; }
template <class H, class T> typename T::type sum(H h, const heap<T>& heap) { return h; }

template <class H, class T> typename T::type same(H h, const seq::list<T>& a, decltype(a) c) { return h; }
template <class G, class U> typename U::type same(G g, const seq::list<U>& b, decltype(b) d) { return g; }  // error
__attribute__((weak)) static int kept;  // error
