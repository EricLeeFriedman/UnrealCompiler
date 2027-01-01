// A call of a member template or an operator() declared "= delete", and the ones beside it that are not.
struct Members {
    template <class T> void refused(T) = delete;
    template <class T> void kept(T) {}
    void operator()(int*) const {}
    void operator()(auto&&) const = delete;
};
struct Plain {
    void operator()(int) const = delete;
};
void use(Members members, Plain plain, int* pointer)
{
    members.kept(1);
    members.refused(1); // error
    members(pointer);
    members(1); // error
    plain(1); // error
}
