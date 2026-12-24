// A default argument that cannot be converted to the parameter's number, enumeration or pointer type is an error.
int global;
enum E { A };
void fine1(int* j = 0);
void fine2(int* j = nullptr);
void fine3(int n = 3, double x = 1);
void fine4(int* p = &global);
void fine5(const char* s = "x", long l = 'a');
void fine6(bool k = true, E e = A);
template <class T> void fine7(T* p = nullptr, int n = sizeof(T));
struct S {
    void member(int* p = 0, bool b = false);
};

void fine8(int* j = false);
void bad1(int* j = true);     // error
void bad2(bool k = nullptr);  // error
void bad3(int* p = 1.5);      // error
void bad4(int n = &global);   // error
