// A definition that its class does not declare does not make the name known to what stands before it.
struct Renamed {
    void user();
    void early() { gone(); }  // error
};
void Renamed::user() { gone(); }  // error
void user(Renamed& r) { r.gone(); }  // error
void Renamed::gone() {}  // error
void after(Renamed& r) { r.gone(); }
namespace space { void kept(); }
void space::kept() { space::dropped(); }  // error
void space::dropped() {}  // error
