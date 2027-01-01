// A virtual destructor that is defined calls its class's operator delete.
struct Virtual {
    virtual ~Virtual() {} // error
    void operator delete(void*) = delete;
};
struct Plain {
    ~Plain() {}
    void operator delete(void*) = delete;
};
