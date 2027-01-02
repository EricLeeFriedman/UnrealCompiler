// A header template that the file asks for with a type it is wrong of.
// (The error in it is on line 6, as the asking line of the file that includes it is.)
//
struct NoGo {};
template<class T> T* taken(void* at) {
    T::go();  // error
    return nullptr;
}
