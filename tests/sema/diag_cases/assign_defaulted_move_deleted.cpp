// A move assignment that is defaulted but would be deleted (a member's move assignment is deleted)
// is ignored by overload resolution: the copy assignment takes the rvalue, so the class is
// move-assignable, and a function template asking so can be called.
struct Member {
    Member() = default; // plain-data-ok: the case is about assignment
    Member(const Member&) = default; // plain-data-ok: the case is about assignment
    Member& operator=(const Member&); // plain-data-ok: the case is about assignment
    Member& operator=(Member&&) = delete; // plain-data-ok: the case is about assignment
};
struct Holder {
    Member m;
    Holder& operator=(const Holder&) = default; // plain-data-ok: the case is about assignment
    Holder& operator=(Holder&&) = default; // plain-data-ok: the case is about assignment
};
template <bool B> struct Enable {};
template <> struct Enable<true> { typedef void type; };
template <class T> typename Enable<__is_assignable(T&, T&&)>::type swap_like(T&, T&);
void f(Holder& a, Holder& b) { swap_like(a, b); }
