// What a return statement calls is instantiated where the return type is deduced from it.
template <class T> int refuses(T) { static_assert(sizeof(T) == 0, "no"); return 0; } // error
template <class T> auto passes_on(T value) { return refuses(value); }
template <class T> int accepts(T) { static_assert(sizeof(T) != 0, "fine"); return 0; }
template <class T> auto passes_on_too(T value) { return accepts(value); }
auto plain() { return accepts('c'); }
void use()
{
    (void)passes_on(1);
    (void)passes_on_too(2);
    (void)plain();
}
