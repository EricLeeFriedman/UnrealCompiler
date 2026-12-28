struct Z { void z() {} };
template <class T> struct Uses : Z { using Z::z; };
template void Uses<int>::z(); // error
