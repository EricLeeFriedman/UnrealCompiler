// A variable template that is only declared, as it is used with arguments: its specialization
// is a variable defined elsewhere.
template <class T> extern T pi;
template <class T> extern const T half;

int use() { return pi<int> + half<int>; }
