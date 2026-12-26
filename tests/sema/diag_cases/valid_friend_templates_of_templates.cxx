// A friend template that takes a template, declared in a class template and again after it: one template.
template <typename T> struct Box { T value; };
template <template <typename> class Holder> struct Keeps {
    template <template <typename> class Other> friend bool alike(const Keeps<Other>& other);
    template <class Result, template <typename> class Other> friend Result taken(Keeps<Other> from);
};
template <template <typename> class Other> bool alike(const Keeps<Other>& other);
template <class Result, template <typename> class Other> Result taken(Keeps<Other>) { return Result(); }
int use() {
    Keeps<Box> keeps;
    return alike(keeps) ? taken<int>(keeps) : 1;
}
