// The one of "operator T() const&" and "operator T() &&" that is not called reads no body.
template<class T> struct NotNull {
    T value;
    operator T() const& { return value; }
    operator T() && { return (T&&)value; }
};
struct Moved { Moved(); Moved(const Moved&) = delete; Moved(Moved&&); };
void take(Moved);
Moved returned(NotNull<Moved> n) { return (NotNull<Moved>&&)n; }
void made(NotNull<Moved> n) { Moved m = (NotNull<Moved>&&)n; }
void passed(NotNull<Moved> n) { take((NotNull<Moved>&&)n); }
void bound(NotNull<Moved> n) { const Moved& r = (NotNull<Moved>&&)n; (void)r; }
void in_parentheses(NotNull<Moved> n) { Moved m((NotNull<Moved>&&)n); }
// One to another type beside it: the body of the one called is read.
struct Empty {};
template<class T> struct Two {
    operator int() const { T t; return t.size; }  // error
    operator bool() const { return true; }
};
int number(Two<Empty> t) { int i = t; return i; }
