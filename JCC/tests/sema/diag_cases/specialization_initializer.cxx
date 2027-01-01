// An explicit specialization's "(...)" initializer is checked.
template <class T> int tv;
template <> int tv<int>("s"); // error
template <> int tv<char>(1);
