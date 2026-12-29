template<class T> int v = 0;
template<class T, class U> int w = 0;
int a = v<int, int>; // error
int b = w<int>; // error
int c = v<3>; // error
int d = v<int>;
