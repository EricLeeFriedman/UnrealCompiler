struct B { virtual void Serialize(int x); virtual void Tick(); };
struct D : B {
    void Serialize(float x) override;  // error
    void Tik() override;  // error
    void Tick(int) final;  // error
    void Tick() override;
};
struct E { void f() override; };  // error
