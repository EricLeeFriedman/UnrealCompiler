template <class T> requires (sizeof(T) > 1) struct I;
template <class T> struct I {}; // error
template <class T> struct J;
template <class T> requires (sizeof(T) > 1) struct J {}; // error
template <class T> requires (sizeof(T) > 1) struct K;
template <class T> requires (sizeof(T) > 1) struct K {};
template <class T> concept Big = sizeof(T) > 1;
template <Big T> struct L;
template <Big T> struct L {};
