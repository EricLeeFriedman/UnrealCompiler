// A destructor is needed, and must be usable, for the elements of "new T[n]", a temporary that a reference holds, an exception
// object, and the bases and members that a destructor destroys.
class Hidden { ~Hidden() = default; friend class Friend; };
struct Gone { ~Gone() = delete; };

void hidden() {
    Hidden* p = new Hidden[3];  // error
    const Hidden& r = Hidden();  // error
}
void gone() {
    Gone* p = new Gone[3];  // error
    const Gone& r = Gone();  // error
}
struct Base : Hidden {  // error
    ~Base() {}
};
struct Member {
    Hidden h;  // error
    ~Member() {}
};
struct Kept { protected: ~Kept() = default; };
struct FromKept : Kept { ~FromKept() {} };
struct Holds { Gone* g; ~Holds() {} };

class Friend : Hidden {
    ~Friend() {}
    void f() {
        Hidden* p = new Hidden[3];
        const Hidden& r = Hidden();
    }
};
struct Fine { ~Fine(); };
void fine() {
    Fine* p = new Fine[3];
    const Fine& r = Fine();
    throw Fine();
}
struct FromGone : Gone {    // error
    ~FromGone() {}
};
