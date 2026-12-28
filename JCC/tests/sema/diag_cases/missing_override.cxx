// flags: -Winconsistent-missing-override
struct Base {
    virtual void one();
    virtual void two();
    virtual void three();
    virtual ~Base();
};
struct Marks : Base {
    void one() override;
    void two();  // error
    virtual void three();  // error
    ~Marks();
    virtual void fresh();
};
struct Marks2 : Base {
    void one();  // error
    void two() override;
    void three() final;
};
struct MarksNone : Base { void one(); void two(); };
struct MarksFinalOnly : Base { void one() final; void two(); };
template <class T> struct Temp : Base { void one() override; void two(); };
