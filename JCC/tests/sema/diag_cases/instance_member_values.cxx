// A member's own value that does not convert to the member's type in a use of the template.
template<class T> struct Words { T x = "a"; };  // error
void words() { Words<int> r; (void)r; }
template<class T> struct Pointer { T* p = 5; };  // error
void pointer() { Pointer<int> r; (void)r; }
template<class T> struct Nothing { T x = nullptr; };  // error
void nothing() { Nothing<int> r; (void)r; }

template<class T> struct Zero { T x = 0; T y = {}; };
void zero() { Zero<int> a; Zero<float> b; Zero<int*> c; (void)a; (void)b; (void)c; }
template<class T> struct Given { T x = "a"; Given() : x() {} };
void given() { Given<int> r; (void)r; }
template<class T> struct Text { T x = "a"; };
void text() { Text<const char*> r; (void)r; }
template<class T> struct Unused { T x = "a"; };
void unused(Unused<int>* r) { (void)r; }
