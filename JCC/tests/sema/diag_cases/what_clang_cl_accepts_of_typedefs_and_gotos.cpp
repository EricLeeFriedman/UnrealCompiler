// As clang-cl has them (-fms-compatibility): a typedef declared again in a class with the same type,
// and a goto past an initialized variable. A typedef of another type is still an error.
struct S {
    typedef int N;
    typedef int N;
    typedef S Self;
    typedef Self Self;
    typedef int M;
    typedef char M; // error
};

int past_initialization(int n) {
    goto done;
    int x = n;
done:
    return n;
}
