// In a template a name before "<" that no ">" closes is no template: one that nothing declares is an error there.
template<class T> int compare(T a, int b) {
    return InA < b ? -1 : 1;  // error
}
template<class T> int found_later(T a) {
    return make<int>(a);
}
struct X {};
template<class T> T make(X);
