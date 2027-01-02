class Outer {
    class Hidden {};
    friend struct Friendly;

public:
    struct Shown {};
};

struct Friendly : Outer::Hidden {};
struct Open : public Outer::Shown {};
struct Closed : public Outer::Hidden {}; // error
struct Also : Open, private Outer::Hidden {}; // error
template<class T>
struct Templated : public Outer::Hidden {}; // error
