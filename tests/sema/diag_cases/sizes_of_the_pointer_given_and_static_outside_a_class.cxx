// flags: -Wsizeof-pointer-memaccess
typedef __SIZE_TYPE__ size_t;
extern "C" void* memset(void*, int, size_t);
extern "C" void* memcpy(void*, const void*, size_t);
extern "C" void* memmove(void*, const void*, size_t);

struct Node { int n; Node* next; char* text; };

// A size of the pointer given itself, or of its type where that points to a class.
void sizes(Node* node, char* bytes, int* numbers, Node** nodes, void* any, char** texts) {
    memcpy(bytes, numbers, sizeof(bytes));  // error
    memcpy(bytes, numbers, sizeof numbers);  // error
    memcpy(node, bytes, sizeof(Node*));  // error
    memset(node->next, 0, sizeof(node->next));  // error
    memset(node->text, 0, sizeof(node->text));  // error
    memset(node + 1, 0, sizeof(node));  // error
    memset(nodes, 0, sizeof(nodes));  // error
    char* next;
    memmove(&next, bytes, sizeof(char*));
    memmove(bytes, texts, sizeof(char*));
    memset(bytes, 0, sizeof(next));
    memset(node->text, 0, sizeof(node->next->text));
    memset(any, 0, sizeof(any));
    memset(nodes, 0, sizeof(Node**));
}

// "static" is written in the class only: an error of a function, and of a member template a warning (-Wmicrosoft-template).
struct Holder {
    static int plain();
    template <int I> static int numbered();
    template <class T> static auto typed(T value);
};
static int Holder::plain() { return 1; }  // error
template <int I> static int Holder::numbered() { return I; }
template <class T> static auto Holder::typed(T value) { return value; }

int use() { return Holder::plain() + Holder::numbered<2>() + Holder::typed(3); }
