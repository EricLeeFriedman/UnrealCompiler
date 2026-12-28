// "template" alone, with no "<>" after it, asks for an instance and defines nothing.
template <typename T> struct Box { int size(); T value; };
template <class T> int Box<T>::size() { return 1; }
template <class T> void take(T) {}

template int Box<char>::size() { return 2; }  // error
template void take<int>(int) {}  // error
template void take(char) {}  // error
template void take(long);
template <> void take(short) {}
template struct Box<long> { int other; };  // error
template struct Box<short>;

namespace apart {
template void never_declared(int i) {}  // error
int uses() {
    never_declared(5);  // (told once)
    return 0;
}
}  // namespace apart
