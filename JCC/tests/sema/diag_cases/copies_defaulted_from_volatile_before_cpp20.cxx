// predefines: #define _MSVC_LANG 201703L
// (Before C++20 no copy is defaulted from a volatile object and no move from a const one.)
struct B { B(B&&) = default; B(volatile B&) = default; }; // error
struct C { C& operator=(const C&&) = default; }; // error
struct D { D(const D&&) = default; }; // error
struct E { E(const E&) = default; E(E&) = default; E& operator=(const E&) = default; E& operator=(E&&) = default; };
struct F { void i(); void i() const &; }; // error
