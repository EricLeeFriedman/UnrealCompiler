// A class with a member of type void has no layout; its static_asserts are still checked.
template <class E> struct Refuses { static_assert(sizeof(E*) == 0, "no"); using type = E; type value{}; }; // error
template <class E> struct Accepts { static_assert(sizeof(E*) != 0, "fine"); using type = E; type value{}; };
template <class E> struct Attributed { [[no_unique_address]] E value{}; }; // error
void use()
{
    Refuses<void> refused;
    Accepts<int> accepted;
    Attributed<void> attributed;
    Attributed<int> fine;
}
