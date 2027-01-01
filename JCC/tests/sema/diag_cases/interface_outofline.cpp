struct __declspec(uuid("00000000-0000-0000-C000-000000000046")) IUnknown { void foo(); };
__interface NoError : public IUnknown {};
void IUnknown::foo() {}
__interface HasError : public IUnknown {}; // error
