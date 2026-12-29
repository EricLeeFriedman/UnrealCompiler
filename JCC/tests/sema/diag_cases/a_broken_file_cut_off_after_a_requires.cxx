// A file cut off inside a requires expression in if constexpr.
template <class> int answers() {
    if constexpr (requires () {} run()) {  // error
        answers<int>()
    }
