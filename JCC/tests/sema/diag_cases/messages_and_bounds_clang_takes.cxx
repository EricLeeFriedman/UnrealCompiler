// An object as the message of a static_assert is only a warning before C++26, and the macros of "#pragma clang optimize" are put in.
#define OFF off
#pragma clang optimize OFF
struct Text {
    constexpr int size() const { return 1; }
    constexpr const char* data() const { return "x"; }
};
static_assert(sizeof(int) == 4, Text{});
static_assert(sizeof(int) == 4, ("four"));  // error
static_assert(sizeof(int) == 4, 4);         // error
