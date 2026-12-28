// A dynamic_cast to a class that is only declared is no cast.
namespace d1 { struct Z; struct Y { virtual ~Y(); }; void f(Y& y) { (void)dynamic_cast<Z&>(y); } } // error
namespace d2 { struct Z; struct Y { virtual ~Y(); }; void f(Y* y) { (void)dynamic_cast<Z*>(y); } } // error
namespace ok_down { struct Y { virtual ~Y(); }; struct Z : Y {}; void f(Y& y, Y* p) { (void)dynamic_cast<Z&>(y); (void)dynamic_cast<Z*>(p); (void)dynamic_cast<void*>(p); } }
namespace ok_template { struct Y { virtual ~Y(); }; template<class T> struct D : Y {}; void f(Y& y) { (void)dynamic_cast<D<int>&>(y); } }
