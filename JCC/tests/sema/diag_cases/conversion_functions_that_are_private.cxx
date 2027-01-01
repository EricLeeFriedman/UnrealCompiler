// A conversion function that is private is refused where it is used to make or assign a class, too.
struct T { int v; };
class G { T held; operator const T&() const { return held; } };
class H { T held; operator T() const { return held; } };
struct Open { T held; operator const T&() const { return held; } };
void take(const T&);
void f() {
    G g; H h; Open o;
    take(g);  // error
    T a = g;  // error
    T b; b = h;  // error
    take(o); T c = o; b = o;
}
