// A variable named main in the global namespace.
int main = 0;  // error
namespace inner { int main = 0; }
