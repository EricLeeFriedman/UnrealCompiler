// flags: -Werror -Wdeprecated-declarations -Wno-deprecated-declarations
template <class T> class [[deprecated]] Whole {};
Whole<char> w1;
