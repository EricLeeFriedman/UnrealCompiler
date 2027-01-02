// The header of a_header_template_given_a_type_that_does_not_convert.cxx: each template stands on the line where that file is marked.
#pragma once

template <class F> bool returns_bool(F f) { return f(); }
template <class F> int* returns_pointer(F f) { return f(); }
enum class One { x }; template <class F> int returns_number(F f) { return f(); }
template <class F> void assigns(F f) { bool b = f(); (void)b; }
template <class F> void drops(F f) { return f(); }
template <class F> long widens(F f) { return f(); }
template <class P> struct Held { P p; decltype(auto) get() const { return *p; } }; template <class P> concept Readable = requires(Held<P> h) { h.get(); };
