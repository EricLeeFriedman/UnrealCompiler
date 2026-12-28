template <class T> bool a = false;
template <class T> bool a<T*> = true;
template <class T> bool a<T*> = false; // error
template <class T> bool a<T&> = false;
template <class T> bool a<const T> = false;
template <class T> extern bool b;
template <class T> extern bool b<T*>;
template <class T> bool b<T*> = true;
