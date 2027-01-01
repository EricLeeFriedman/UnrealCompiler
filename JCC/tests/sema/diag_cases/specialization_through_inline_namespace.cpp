// "N::f" may name a member of an inline namespace of N, and is then specialized there.
namespace N { inline namespace v0 { template <class T> int f(T) { return 10; } template <class T> int var = 70; } }
namespace N { inline namespace v0 { template <> int N::f<char*>(char*) { return 1; } } }
namespace N { inline namespace v0 { template <> int ::N::var<char*> = 3; } }
namespace N { template <class T> int g(T); inline namespace v0 { struct A {}; } }
namespace N { inline namespace v0 { template <> int N::g<char*>(char*) { return 1; } } } // error
