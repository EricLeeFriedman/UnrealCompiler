// A number assigned to by an operator template that takes it as const, and an object: the built-in operator takes the number better.
struct S { operator long long() const { return 0; } }; template<int N>struct K{static constexpr int n=N;}; struct S4 { operator int&(); };
template<class T,class U>K<26> operator+=(const T&,const U){return {};} template<class T,class U>K<27> operator-=(T&,const U&){return {};}
template<class T>K<27> operator++(const T&){return {};}
enum E { e };
void f(int i, S s, char* p, S4 t, E x) { 
  i += s;  // error
  p += s;  // error
  i -= s;
  s += i;
  s += s;
  x += s;
  t += i;
  t += s;
}
