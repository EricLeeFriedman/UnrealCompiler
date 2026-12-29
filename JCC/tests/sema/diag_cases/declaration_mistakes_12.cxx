// A function that may throw for a pointer that promises it will not.
void may();
void never() noexcept;
void old_never() throw();
void __declspec(nothrow) marked();
void both(int);
void both(int, int) noexcept;
struct S { static void may_too(); };
void (*global)() noexcept = &may; // error
void locals() {
    void (*a)() noexcept = &never;
    void (*b)() noexcept = old_never;
    void (*c)(int, int) noexcept = &both;
    void (*d)() = &may;
    void (*e)() noexcept = &may; // error
    void (*f)() noexcept = S::may_too; // error
    a = &never;
    auto quiet = []() noexcept {};
    auto loud = [] {};
    void (*g)() noexcept = +quiet;
    void (*h)() noexcept = marked;
    void (*i)() noexcept = &marked;
    void (*j)() noexcept = loud; // error
}

// Braces around an enumerator of another scoped enumeration.
enum class Fruit { apple };
enum class Tool { saw };
enum Plain { one };
enum Fixed : int { two };
void enums(Tool given) {
    Fruit a{Tool::saw}; // error
    Fruit b{given}; // error
    Fruit c{Fruit::apple};
    Fruit d{1};
    Fruit e{one};
    Fixed f{one};
    Fixed g{two};
}

// The same of a variable at namespace scope given its value in parentheses.
int text("s"); // error
int* number(1); // error
Fruit wrong(Tool::saw); // error
struct Empty {};
Empty nothing;
int of_object(nothing); // error
int right(1);
int* none(nullptr);
Fruit fruit(Fruit::apple);
const char* word("s");
double wide(1.5f);
