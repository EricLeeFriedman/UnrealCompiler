// "s << L'a'" where the operator template that takes it best is deleted, as the library's streams have it.
template<class C, class Traits = int> struct Stream { Stream& operator<<(int); Stream& operator<<(const void*); };
template<class C> struct Text : Stream<C> {};
template<class C, class Tr> Stream<C, Tr>& operator<<(Stream<C, Tr>&, C);
template<class C, class Tr> Stream<C, Tr>& operator<<(Stream<C, Tr>&, char);
template<class Tr> Stream<char, Tr>& operator<<(Stream<char, Tr>&, char);
template<class Tr> Stream<char, Tr>& operator<<(Stream<char, Tr>&, const char*);
template<class Tr> Stream<char, Tr>& operator<<(Stream<char, Tr>&, wchar_t) = delete;
template<class Tr> Stream<char, Tr>& operator<<(Stream<char, Tr>&, const wchar_t*) = delete;
void write(Text<char>& s, Stream<char>& o, Stream<wchar_t>& w, const wchar_t* text) {
    wchar_t array[] = L"text";
    s << wchar_t();  // error
    s << array;  // error
    s << text;  // error
    o << wchar_t();  // error
    o << array;  // error
    o << L"text";  // error
    s << 'a' << "abc" << 1;
    o << 'a' << "abc" << 1;
    w << L'a' << 'a' << 1;
}
struct Other { Other& operator<<(int); };
Other& operator<<(Other&, wchar_t) = delete;
void write(Other& o) {
    o << L'a';  // error
    o << 1;
}
