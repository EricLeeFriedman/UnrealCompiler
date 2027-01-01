// flags: -Wdeprecated-declarations
// A class marked deprecated, written as an argument of the template a declaration's type is made of.
template <class T> struct Traits {};
template <> struct [[deprecated]] Traits<char> {};
template <class T> struct Box {};
Box<Traits<char>> direct; // error
Box<Box<Traits<char>>> nested; // error
Box<Traits<int>> fine;
using Alias = Box<int>;
Alias through;
