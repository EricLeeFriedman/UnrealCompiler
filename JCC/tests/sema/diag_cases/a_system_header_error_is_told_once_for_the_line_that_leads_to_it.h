// A header of the system's for the case of the same name: two things are wrong with what it is given, and one is told.
#pragma clang system_header
template <class T> void inner(T t) { t.first();
    t.second(); }
template <class T> void outer(T t) { inner(t); }
