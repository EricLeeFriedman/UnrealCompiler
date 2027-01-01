// An "__interface" derives only from interfaces, from "::IUnknown" with its uuid, and from classes that hold nothing and lead to it.
extern "C++" struct __declspec(uuid("00000000-0000-0000-C000-000000000046")) IUnknown { void foo(); template <typename T> void bar(T) {} };
struct PageBase : public IUnknown {};
struct Page3 : public PageBase {};
struct Page4 : public PageBase {};
__interface PropertyPage : public Page4 {};
__interface IF1 {};
__interface PP : IUnknown, IF1 {};
__interface PP2 : PP, Page3, Page4 {};
struct Page5 : public Page3, Page4 {};
__interface Bad1 : public Page5 {}; // error
struct bad_base : IF1 {};
__interface Bad2 : public bad_base {}; // error
struct Held { int x; };
__interface Bad3 : public Held {}; // error
namespace NS { struct __declspec(uuid("00000000-0000-0000-C000-000000000046")) IUnknown {}; __interface Bad4 : public IUnknown {}; } // error
struct Class : public Held, IF1 {};
