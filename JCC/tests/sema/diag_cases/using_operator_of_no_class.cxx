template <class... B> struct c_over : B... { using operator()...; }; // error
