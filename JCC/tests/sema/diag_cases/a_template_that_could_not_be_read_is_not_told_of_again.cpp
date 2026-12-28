// The error is in the template: its name is not one that nothing declares.
template <int = ..., int = 0> struct Unread {};  // error

Unread<0> a;
