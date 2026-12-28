// flags: --ir --check-sources
// A function template that a call does not choose instantiates nothing, though its template parameters are those of the one
// chosen: std::get of a tuple of references, with std::get of a variant declared (the variant may hold none).
template <class T> constexpr bool is_reference = false;
template <class T> constexpr bool is_reference<T&> = true;

template <class... Ts> struct Tuple { int first; };
template <class... Ts> struct Variant {
    static_assert(!(is_reference<Ts> || ...));
    constexpr int& storage() { return at; }
    int at;
};

template <unsigned I, class... Ts> constexpr int& get(Tuple<Ts...>& t);
template <unsigned I, class... Ts> constexpr int& get(Tuple<Ts...>& t) { return t.first; }
template <unsigned I, class... Ts> constexpr decltype(auto) get(Variant<Ts...>& v) { return v.storage(); }

int first_of(Tuple<short&, short&>& t) { return get<0>(t); }
int kept_in(Variant<short, int>& v) { return get<0>(v); }
