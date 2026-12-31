// A constant whose constructor keeps its own address has a value: a static_assert on it is judged.

struct Self {
    int value;
    const Self* self;
    constexpr Self(int x) : value(x), self(this) {}
    constexpr Self(const Self& o) : value(o.value), self(this) {}
};

struct Within {
    int numbers[2];
    const int* second;
    constexpr Within() : numbers{1, 2}, second(&numbers[1]) {}
};

template <class T>
struct Holder {
    static constexpr Self one = 7;
    static constexpr Self two[2] = {1, T(2)};
};

constexpr Self kOne = 3;
constexpr Self kTwo[2]{5, 3};
constexpr Self kCopy = kOne;
constexpr Within kWithin;

static_assert(kOne.value == 3 && kOne.self == &kOne);
static_assert(kTwo[1].self->value == 3 && kTwo[1].self == kTwo + 1);
static_assert(kCopy.self == &kCopy);
static_assert(*kWithin.second == 2);
static_assert(Holder<int>::one.self->value == 7);
static_assert(Holder<int>::two[1].self == &Holder<int>::two[1]);

static_assert(kOne.value == 4);           // error
static_assert(kOne.self == nullptr);      // error
static_assert(kOne.self != &kOne);        // error
static_assert(kTwo[1].self->value == 5);  // error
static_assert(kTwo[1].self == kTwo);      // error
static_assert(kCopy.self == &kOne);       // error
static_assert(*kWithin.second == 1);      // error
static_assert(Holder<int>::one.self->value == 6);                 // error
static_assert(Holder<int>::two[1].self == &Holder<int>::two[0]);  // error
