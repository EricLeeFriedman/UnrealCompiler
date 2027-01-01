// A name that only a scoped enum, or a namespace that nothing opens, declares, written alone.
enum class Color { Visible, Hidden };
namespace Verbosity { enum Type { Warning, Log }; }
struct S {
    Color get(bool b) { return b ? Visible : Color::Hidden; } // error
    int level() { auto f = [this]() { return size == Warning; }; return f(); } // error
    Color fine() { return Color::Visible; }
    int also() { return Verbosity::Warning; }
    int size;
};
namespace Opened { enum Type { Shown }; }
using namespace Opened;
struct T { int f() { return Shown; } };
struct U { enum class Mode { Fast }; using enum Mode; Mode f() { return Fast; } };
