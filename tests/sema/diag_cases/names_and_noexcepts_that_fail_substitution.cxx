// What a function template's own declaration cannot name with the arguments given takes the template out of the call.
struct Class { Class(); int k; };
struct Derived : Class {};
struct Flag { static bool value; static constexpr bool known = true; };

template <class T> void constructor(typename T::Class*) = delete;  // ("Class::Class" names the constructor)
template <class T> void constructor(...);
template <class T> char inherited(typename T::Class*);
template <class T> int inherited(...);

template <class T> void quiet(void() noexcept(T::value)) = delete;  // (no constant)
template <class T> void quiet(...);
template <class T> char told(void() noexcept(T::known));
template <class T> int told(...);

void calls() {
    constructor<Class>(nullptr);
    quiet<Flag>(nullptr);
    static_assert(sizeof(inherited<Derived>(nullptr)) == 1);
    static_assert(sizeof(told<Flag>(nullptr)) == 1);
}

template <class T> void deleted(typename T::Class*) = delete;
void refused() { deleted<Derived>(nullptr); }  // error
