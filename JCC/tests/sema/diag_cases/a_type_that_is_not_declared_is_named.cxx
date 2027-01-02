// flags: --messages
// A type that is not declared is named.
struct Owner {
    const Nowhere& get() const;  // error
};
// says: there is no type named 'Nowhere'
