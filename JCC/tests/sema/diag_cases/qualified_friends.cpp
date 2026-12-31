// A friend written with a qualified name declares nothing: the class or namespace has it already.
namespace Tools {
void reset(int);
inline namespace Inner {
void deeper(int);
}
template <class T> void made(T);
}  // namespace Tools

struct Base {
    void step(int);
    int read() const;
    template <class T> void pick(T);
};

void global_one(int);

class Friendly {
    friend void Tools::reset(int);
    friend void Tools::deeper(int);
    friend void Tools::made(int);
    friend void Base::step(int);
    friend int Base::read() const;
    friend void Base::pick<int>(int);
    friend void ::global_one(int);
    friend void fresh_one(int);
    friend void Tools::reset(float);  // error
    friend void Tools::absent();      // error
    friend void Base::step(float);    // error
    friend int Base::read();          // error
};
