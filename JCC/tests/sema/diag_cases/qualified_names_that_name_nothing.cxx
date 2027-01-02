// "Q::name" of a namespace, class or enumeration known whole names something there, whatever else declares the name.
struct Other {
    void Add(int);
    static int Find(int);
    struct Nested {};
    int Handle;
};
namespace outer {
inline namespace versioned { int kept(int); }
namespace inner { enum Loose { One }; struct Item {}; }
using inner::Item;
namespace used { int brought(int); }
using namespace used;
}
namespace other_name = outer;
enum class Reply { Handled };
typedef unsigned number;
template <class T> struct Holder {};
struct Plain { static int own; };
struct Derived : Plain {};

void valid() {
    outer::kept(1);
    outer::brought(1);
    outer::Item item;
    outer::inner::Loose loose = outer::inner::Loose::One;
    other_name::kept(1);
    int own = Derived::own;
    Holder<Other::Nested> h;
    Reply reply = Reply::Handled;
}
void wrong() {
    outer::Add::Find(1); // error
    other_name::Find(1); // error
    Reply reply = Reply::Handle; // error
    Holder<Plain::Nested> h; // error
    int n = number::Handle; // error
}
