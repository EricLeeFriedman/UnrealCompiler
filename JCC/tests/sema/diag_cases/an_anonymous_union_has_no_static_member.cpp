static union {
    static const int n; // error
    int y;
};
struct S {
    union {
        static const int m; // error
        int x;
    };
    static const int fine = 1;
    union Named { static const int k = 1; int z; };
};
