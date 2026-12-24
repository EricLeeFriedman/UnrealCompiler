// An object made by a constructor call where two constructors are equally good.
struct One { One(int); };
struct Two { Two(int); };
struct Both : One, Two {
    using One::One;
    using Two::Two;
};
struct Own : One, Two {
    using One::One;
    using Two::Two;
    Own(int);
};
struct Wide {
    Wide(long);
    Wide(unsigned);
    Wide(const char*, int);
    Wide(const char*, char);
};

Both both(0);                 // error
Own own(0);
Both copied(both);
Wide wide(0);                 // error
Wide exact(0u);
Wide text("a", 1);
Wide shorter("a", 'b');
Wide between("a", 1L);        // error
Wide no_such("a", "b");       // error

void f() {
    Both local(1);            // error
    Own fine(1);
    Wide w(1);                // error
    Wide l(1L);
    Wide* made = new Wide(2); // error
    made = new Wide(2L);
    (void)Wide(3, 4);         // error
    (void)Wide("a", 4);
    (void)made;
}

template <class T>
struct Holder {
    Holder(T);
    Holder(int, T = T());
};
Holder<char> chars('a');
Holder<char> number(1);

struct Virtual { Virtual(int); };
struct Left : virtual Virtual { using Virtual::Virtual; };
Left left(1);

// The class's own constructor before one it inherits, templates too, where both take the arguments alike.
struct AnyBase { template <class T> AnyBase(T); };
struct AnyOwn : AnyBase { using AnyBase::AnyBase; template <class T> AnyOwn(T, ...); };
AnyOwn any(0);
// An inherited constructor that would copy the class is none of its constructors.
struct Copied;
struct FromCopied { FromCopied(); FromCopied(const Copied&); FromCopied(Copied&&); };
struct FromCopiedToo { FromCopiedToo(); FromCopiedToo(const Copied&); FromCopiedToo(Copied&&); };
struct Copied : FromCopied, FromCopiedToo { using FromCopied::FromCopied; using FromCopiedToo::FromCopiedToo; };
void g(Copied c) { Copied d(static_cast<Copied&&>(c)); Copied e(c); }

// A list of lists makes a class only by a constructor that can take that many: not by a template whose arguments no list
// tells, nor by a copy constructor in turn, so that only one of these fits ("std::stack<int> s({{1}, {2}})").
namespace std {
template <class T> class initializer_list {
    const T* first;
    decltype(sizeof(0)) count;
public:
    const T* begin() const;
    const T* end() const;
};
}  // namespace std
struct Item { Item(int); };
struct Items { Items(std::initializer_list<Item>); Items(const Items&); Items(Items&&); };
struct Stack {
    Stack(const Stack&);
    Stack(Stack&&);
    explicit Stack(const Items&);
    explicit Stack(Items&&);
    template <class I> Stack(I, I);
    template <class A> Stack(const Items&, const A&);
};
void h() { Stack s({{1}, {2}}); Stack t({{1}, {2}, {3}}); }
