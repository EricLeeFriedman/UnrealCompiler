// flags: -Wdangling
// std::move of a value: the parameter is bound to a temporary made of it.
namespace std {
template <class T> T&& move(T& t [[clang::lifetimebound]]);
template <class T> T&& move(T&& t [[clang::lifetimebound]]);
}
void use(int& kept)
{
    int&& gone = std::move(0); // error
    int&& also = std::move(int{}); // error
    int&& fine = std::move(kept);
}
