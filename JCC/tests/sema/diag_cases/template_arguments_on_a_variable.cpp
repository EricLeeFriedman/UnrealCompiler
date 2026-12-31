// "Data<int>(1)" where "Data" is a variable: a comparison with a type (clang: "does not name a template").
void g(int);
struct S {
    int d;
    void n() {
        this->d<int>(1);  // error
    }
};
void f(int Data) {
    int InputData = 0;
    g(Data<int>(1));  // error
    InputData<int>(InputData);  // error
    bool c = Data < InputData > 0;
    g(c);
}
