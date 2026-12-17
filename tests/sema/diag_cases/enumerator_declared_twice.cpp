// An enumerator named twice where one name is looked up is wrong; scoped enums and other namespaces are fine.
enum First { Alpha, Beta };
enum Second { Gamma, Alpha };  // error
enum class Scoped1 { Alpha, Delta };
enum class Scoped2 { Alpha, Delta };
enum Third { Epsilon, Epsilon };  // error
namespace N {
enum Inner { Alpha };
}
