// Two declarations of a function that differ only in the const of what they return, exported or not.
struct V {};
namespace a {
int f();
const int f();  // error
int f();
}
namespace b {
__declspec(dllexport) V Find(const V& o);
const V Find(const V& o) { return o; }  // error
__declspec(dllexport) const V& Get(int i);
V& Get(int i);  // error
__declspec(dllimport) const V Same(int i);
const V Same(int i);
}
