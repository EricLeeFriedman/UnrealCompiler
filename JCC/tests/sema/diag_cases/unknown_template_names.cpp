// A declaration that starts with a template-id of a name nothing declares.
template <class T> struct Known {};
unor<int> g();                                   // error
typedef unor<int> t;                             // error
unor<int> x;                                     // error
typedef Known<int> a;
Known<Known<int>> make();
Known<int> operator+(Known<int>, int);
template <class T> using Alias = T;
Alias<int> al;
typedef unsigned u;
u v;
