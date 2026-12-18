// A data member's default initializer that cannot be converted to the member's type.
struct Holder {
    int* member = true;  // error
    int fine = 4;
    int* null = nullptr;
    bool flag = true;
};
