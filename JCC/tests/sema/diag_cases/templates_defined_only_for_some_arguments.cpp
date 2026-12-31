// A template that is only declared, with partial specializations, is complete for what they take.
template<class T> struct Only;
template<class T> struct Only<T*> {};
template<class T> struct Signature;
template<class R, class... A> struct Signature<R(A...)> {};
template<class T> struct Kind;
template<> struct Kind<char> {};
Only<int*> pointer;
Signature<void(int, float)> function;
Kind<char> character;
Only<int> number;    // error
Signature<int> other;    // error
