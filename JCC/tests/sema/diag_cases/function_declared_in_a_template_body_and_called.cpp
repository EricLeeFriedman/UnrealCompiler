// A function declared in the body of a function template is the namespace's function of that
// name, seen from its declaration on: a call, its address, and a later overload that is not
// seen by an earlier use.
template <typename T>
T WrapToCycle(T degrees) {
    int Wrap(int x, int lower_bound, int upper_bound);

    auto p = Wrap;
    p(1, 0, 360);

    double Wrap(double x, int lower_bound, int upper_bound);

    Wrap(1, 0, 360);
    return Wrap(degrees, 0, 360);
}

int Wrap(int x, int lower_bound, int upper_bound) { return x + lower_bound + upper_bound; }
double Wrap(double x, int lower_bound, int upper_bound) { return x + lower_bound + upper_bound; }

int main() { return WrapToCycle(0) == 360 ? 0 : 1; }
