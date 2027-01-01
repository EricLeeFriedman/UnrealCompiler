// "template" left out of "decltype(&C::Requires<Ts...>)" is taken, as clang-cl takes it.
struct Has { template <class T> int Requires(T); };
template <class C, class... Ts> char (&Models(decltype(&C::Requires<Ts...>)*))[2];
template <class C, class... Ts> char (&Models(...))[1];
static_assert(sizeof(Models<Has, int>(0)) == 2);
