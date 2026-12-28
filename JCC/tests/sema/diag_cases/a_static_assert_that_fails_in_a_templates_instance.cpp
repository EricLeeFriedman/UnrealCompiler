// A static_assert of a template is asked again for each instance that is used.
template <class T> struct Four {
    static_assert(sizeof(T) == 4, "four"); // error
    T t;
};
Four<int> fits;
Four<char> too_small;
Four<char>* only_named_again;

template <class T> int in_a_function(T) {
    static_assert(sizeof(T) == 4, "four"); // error
    return 0;
}
int a = in_a_function(1) + in_a_function('a');

template <class T> struct Members {
    int used() {
        static_assert(sizeof(T) == 4); // error
        return 1;
    }
    int never() {
        static_assert(sizeof(T) == 9);
        return 1;
    }
};
int b = Members<int>().used() + Members<char>().used();

template <class T> int in_a_branch(T) {
    if constexpr (sizeof(T) == 1) {
        static_assert(sizeof(T) == 1);
        return 1;
    } else {
        static_assert(sizeof(T) == 4, "branch"); // error
        return 2;
    }
}
int c = in_a_branch('a') + in_a_branch(1) + in_a_branch(1.0);

template <class T> constexpr bool False = false;
template <class T> int not_for_any(T) {
    static_assert(False<T>, "not for any type"); // error
    return 0;
}
int d = not_for_any(1);

// What is only named, or only an operand that is not evaluated, asks nothing.
template <class T> T&& make() noexcept {
    static_assert(false, "never called");
}
template <class T> struct Never {
    static_assert(sizeof(T) == 9);
};
Never<int>* pointer;
template <class T> bool operand(T t) { return noexcept(in_a_branch(make<T>())) || sizeof(make<T>()) == 1; }
bool e = operand(1) || noexcept(in_a_branch(make<int>()));

// Nor does a variable that is only declared, or the branch of an "if constexpr" that is not taken, in no template either.
extern Never<int> elsewhere;
struct Holds {
    static Never<int> shared;
    Never<int> made();
};
Holds holds;
template <class T> int never_here() {
    static_assert(False<T>, "in no branch taken");
    return 0;
}
int in_a_plain_function() {
    if constexpr (sizeof(int) == 5) {
        return never_here<int>();
    } else {
        return in_a_branch('a');
    }
}

// Nor does what a template's own body calls, or a generic lambda's, until there is an instance of it. (A constexpr function, or one
// whose return type is deduced, may be needed to read the template.)
template <class T> void only_in_a_template() {
    static_assert(sizeof(T) == 0, "no use of it");
}
template <class T> struct FromAny {
    template <class U> FromAny(U) {
        static_assert(sizeof(U) == 0, "no use of it");
    }
};
template <class T> int with_no_instance(T t) {
    only_in_a_template<int>();
    void (*pointer)() = only_in_a_template<long>;
    FromAny<int> made(1);
    delete new FromAny<int>(1);
    int sum = t != []() -> decltype(auto) {
        using U = char;
        if constexpr (sizeof(U) == 1) {
            return 'a';
        } else {
            only_in_a_template<char>();
            return 'b';
        }
    }();
    return sum;
}
template <class T> struct WithNoInstance {
    void member() { only_in_a_template<short>(); }
    template <class U> void member_template() { only_in_a_template<short>(); }
    friend void a_friend(WithNoInstance) { only_in_a_template<short>(); }
};
auto generic = [](auto x) { only_in_a_template<short>(); };
template <class T> constexpr int needed() {
    static_assert(sizeof(T) == 1, "needed"); // error
    return 1;
}
template <class T> auto needed_too() {
    static_assert(sizeof(T) == 1, "needed"); // error
    return 1;
}
template <class T> void with_no_instance_either(T t) {
    if (t + needed<int>() + needed_too<int>()) {
        only_in_a_template<short>();
    }
}
template <class T> void instance(T) {
    static_assert(sizeof(T) == 0, "its instance is used"); // error
}
template <class T> void with_an_instance(T) { instance(1); }
void uses_it() { with_an_instance(1); }
int main() { return 0; }
