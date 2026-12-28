namespace a { namespace [[]] b::c {} } // error
inline namespace d::e {} // error
namespace [[]] al = a; // error
namespace f::inline g {}
inline namespace h { namespace [[deprecated]] i {} }
namespace x::y::z {}
