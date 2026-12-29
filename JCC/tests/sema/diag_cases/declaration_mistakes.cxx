// Mistakes in the form of a declaration, each beside what may be written instead.
struct Guarded {
    int x;
    Guarded() try : x(0) {} catch (...) {}
    Guarded(int) try {} int after_try; // error
    void run() : x(0) {} // error
    void tried() try {} catch (int) {}
    Guarded(char) : x(0) {}
};
void untried() try {} int after_untried; // error
namespace Names { struct Item {}; }
using template Names::Item; // error
int not_a_class;
struct FromVariable : not_a_class {}; // error
struct FromNamespace : Names {}; // error
struct Hidden {};
void Hidden();
struct FromHidden : Hidden {};
struct Holder { struct Inner; struct Twice {}; };
struct Holder::Inner {};
struct Holder::Inner {}; // error
struct Holder::Twice {}; // error
template <class T> struct Maker { struct Part; };
template <class T> struct Maker<T>::Part {};
template <> struct Maker<int>::Part {};
template <> int lone; // error
template <class T> int each = 0;
template <> int each<int> = 1;
enum class {}; // error
enum : int { unnamed_value };
int before;
void& nothing = *(void**)0; // error
void*& pointer_reference = *(void**)0;
decltype(auto) empty; // error
decltype(auto) full = before;
