// An object of a class that converts by "operator T&()" is no argument for a "T&&" where overload choice is made, whatever a T can be made of.
struct Text { Text(); Text(const Text&); template <class T> Text(T); };
struct Owner { operator Text&() const; };
struct Row;
struct View { View(); View(const View&); View(const Row&); };
struct Row { operator View&(); operator const View&() const; };
struct Sink { void put(Text&&); static void set(Text&&); void put(int, int); void operator()(Text&&); void operator+(Text&&); };

void one(Text&&);
void show(View&&);
void either(const View&);
void either(View&&);
template <class T> void both(Text&&, T);

void calls(Owner b, Row r, const Row k, Sink s) {
    one(b);  // error
    one(Owner());  // error
    show(r);  // error
    show(k);
    s(b);  // error
    s + b;  // error
    both(b, 1);  // error
    either(r);
    either(k);  // error
    either(static_cast<const View&>(k));
    ::one(b);
    (one)(b);
    Sink::set(b);
    Text&& t = b;
    one(static_cast<Text&&>(b));
    one(Text(b));
}
