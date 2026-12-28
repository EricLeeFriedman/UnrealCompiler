extern "C" void c_one();
extern "C++" { void cpp_one(); }
namespace N { extern "C" { int c_two; } namespace M {} }
void valid() {
    namespace A = N::M;
    using namespace A;
    struct Local { void f() {} static int g() { return 1; } };
    auto l = [] { return 0; };
    int declared(int);
    extern void also_declared();
}
extern "D" void d(); // error
void f0() { extern "C" void g(); } // error
void f1() { namespace Q {} } // error
void f2() { void g() {} } // error
void after_them() {}
