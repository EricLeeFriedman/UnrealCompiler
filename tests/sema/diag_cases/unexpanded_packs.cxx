template<class... T> void Take(T...);
template<class... T> void Run(T... Args) {
    Take(Args);  // error
    int X = Args;  // error
    T Y;  // error
    Take(Args...);
    ((void)Args, ...);
    Take([&] { int Z = Args; return Z; }()...);
}
template<class... T> struct FHolder {
    T Member;  // error
    using All = void(T...);
    static const int Count = sizeof...(T);
};
template<class... T> int Sum(T... Args) {
    return Args + 1;  // error
}
