// The names a class gives its reference, void and own types, in declarations that are right and in some that are not.
struct List {
    typedef int value_type;
    typedef int& reference;
    typedef const int& const_reference;
    typedef void nothing;
    typedef int row[2];
    using self = List;
    List(const List&);
    List(List);                                         // error
    [[nodiscard]] reference at(unsigned index);
    [[nodiscard]] const_reference at(unsigned index) const;
    List copy(List other, List* next = nullptr);
    self& operator=(const self&);
    reference* pointer_to();                            // error
    void takes(const_reference* each);                  // error
    void takes_two(const_reference one, reference& two);
    row returns_an_array();                             // error
    nothing clear(nothing);
    void two(nothing, int);                             // error
    [[nodiscard]] static int count() const;             // error
    List member;                                        // error
};
template <class T> struct Holder {
    typedef T* row;
    typedef T value_type;
};
Holder<int>::row held(Holder<int>::value_type value);

struct Base {
    virtual int size() const;
    virtual ~Base();
    int plain();
};
struct Derived : Base {
    long size() const;                                  // error
    int plain();
    ~Derived() override;
};
struct Other : Base {
    static int size();
    int plain() override;                               // error
    int another() override;                             // error
};
struct Own {
    typedef Own same;
    Own(same);                                          // error
    Own(int, same);
};
