// A pack that is not last has as many elements as its template pack is given.
template <class T> struct Fixed {
    typedef const char* name;
};
struct Base {};
template <class VT, class... Fields>
void metric(const char* name, typename Fixed<Fields>::name... field_names, const Base&) {}

void valid() {
    Base b = {};
    metric<int, const char*>("a", "b", b);
    metric<int>("c", b);
}

void invalid() {
    Base b = {};
    metric<int, const char*>("a", b);  // error
}
