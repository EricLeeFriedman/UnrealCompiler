int plain(int i, int = (1 + 2));
int block(int i, int = ({ 1; }));                                   // error
template <int N = ({ 1; })> struct A {};                            // error
template <int N = (1)> struct B {};
void use() {
    auto f = [](int = ({ 1; })) {};                                 // error
    int x = ({ 1; });
}
