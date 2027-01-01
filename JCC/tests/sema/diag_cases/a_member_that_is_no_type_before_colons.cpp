// "ChildSlot::f()" where "ChildSlot" is only a member of a base, or a parameter.
struct B {
    int ChildSlot;
};
struct A : B {
    void g() {
        ChildSlot::CeilToFloat(1);  // error
    }
};
void f(int InToolkit) {
    InToolkit::Get();  // error
}
