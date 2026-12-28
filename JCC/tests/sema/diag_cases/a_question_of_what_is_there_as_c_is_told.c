// C is told of its attributes and of no trait of C++'s.
#if !defined(__has_c_attribute) || __has_c_attribute(nodiscard) != 202003L || __has_c_attribute(fallthrough) != 201910L
#error "the attributes of C"
#endif
#if __has_cpp_attribute(nodiscard) || __has_builtin(__is_same_as) || !__has_builtin(__builtin_types_compatible_p)
#error "what C is not told"
#endif
