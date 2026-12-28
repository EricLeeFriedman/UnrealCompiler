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
typedef struct { static const int y = 1; } Unnamed; // error
typedef struct Named { static const int y = 1; } Also;
struct Holds {
    struct {
        static int z; // error
    } member;
    struct Inner { static int fine_too; };
};
struct {
    struct Deep { static int no; } d; // error
} holder;
struct Fine { struct Deeper { struct Deepest { static int yes; }; }; };
