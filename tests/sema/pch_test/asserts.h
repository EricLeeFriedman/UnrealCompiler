// What a header states is checked also where only source files are (--check-sources).
static_assert(sizeof(int) == 4);
static_assert(sizeof(int) == 5);
template <class T> struct Small { static_assert(sizeof(T) < 5); T value; };
