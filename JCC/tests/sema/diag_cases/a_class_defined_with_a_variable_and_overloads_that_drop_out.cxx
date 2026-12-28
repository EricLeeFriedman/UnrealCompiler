// The members of a class defined where a variable is declared are looked at themselves, not as the variable's type:
// an overload of theirs that enable_if leaves out for some argument is no error of the variable.
template <bool B, class T = void> struct enable_if {};
template <class T> struct enable_if<true, T> { using type = T; };
template <bool B, class T = void> using enable_if_t = typename enable_if<B, T>::type;
template <class T> struct Holds { T value; };

struct Visitor {
    class Data {
    public:
        template <class T> enable_if_t<__is_same(T, int)> set(const T& n) { number = n; }
        template <class T> enable_if_t<__is_same(T, char)> set(const T& n) { letter = n; }
        template <class T> enable_if_t<__is_same(T, int), T> get() const { return number; }
        template <class T> enable_if_t<__is_same(T, char), T> get() const { return letter; }

    private:
        int number;
        char letter;
    } current;

    int run() {
        current.set(1);
        current.set('a');
        return current.get<int>() + current.get<char>();
    }
};

struct Bad {
    struct Inside {
        Holds<int, int> many;  // error
    } inside;
    Holds<int, int> more;  // error
};

int use() {
    Visitor v = {};
    return v.run();
}
