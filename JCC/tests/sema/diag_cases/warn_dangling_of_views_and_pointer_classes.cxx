// flags: -Werror -Wdangling
// A view or another [[gsl::Pointer]] class assigned, or made from, what a temporary held, as clang has it.
namespace std {
template <class C> struct basic_string_view { basic_string_view(); basic_string_view(const C*); };
template <class C> struct basic_string { basic_string(); basic_string(const C*); ~basic_string(); operator basic_string_view<C>() const; };
using string = basic_string<char>; using string_view = basic_string_view<char>;
template <class T> struct unique_ptr { ~unique_ptr(); T* get() const; T& operator*() const; };
template <class T> struct shared_ptr { ~shared_ptr(); T* get() const; T& operator*() const; };
template <class T> struct optional { ~optional(); T& value(); T& operator*(); };
template <class T> struct stack { ~stack(); T& top(); };
template <class T> struct queue { ~queue(); T& front(); };
}
std::string ms(); std::unique_ptr<int> mu(); std::shared_ptr<int> msh(); std::optional<int> mo(); std::stack<int> mst(); std::queue<int> mq();
struct [[gsl::Owner]] O { O(); ~O(); int* get(); };
struct [[gsl::Pointer]] P { P(); P(const O&); P(const std::string&); P(int*); P(int, const O&); };
O mko();
struct H { std::string_view v; };
void f(std::string& kept, H& h) {
    std::string_view a; a = ms();  // error
    a = std::string("a");  // error
    h.v = ms();  // error
    std::string_view b[2]; b[0] = ms();  // error
    std::string_view c = std::string("c");  // error
    std::string_view d = std::string_view(ms());  // error
    int* e; e = mu().get();  // error
    int& g = *mu();  // error
    int& i = mo().value();  // error
    int& j = mst().top();  // error
    int& k = mq().front();  // error
    P l = mko();  // error
    P m; m = P(mko());  // error
    P n(ms());  // error
    int* o = msh().get();
    int& q = *msh();
    int* r = mko().get();
    P s(1, mko());
    a = kept;
    a = "lit";
    std::string keep = ms();
    a = keep;
    P t; t = P();
}
// A class derived from the library's string is no owner of its own.
struct Named : std::string {};
Named made();
void derived() {
    std::string_view v = made();
    v = made();
    v = std::string();  // error
}
