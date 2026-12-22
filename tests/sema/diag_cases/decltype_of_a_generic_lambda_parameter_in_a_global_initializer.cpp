// A generic lambda written in a namespace-scope variable's initializer, with the call's result
// named by a decltype of its parameter in the trailing return type.
auto Same = [](auto t) -> decltype(t) { return t; };
auto Wider = [](auto t) -> decltype(true ? t : 0L) { return {}; };
auto Sum = [](auto t) -> decltype(t + 0.5) { return {}; };

static_assert(__is_same(decltype(Same(1)), int));
static_assert(__is_same(decltype(Wider(1)), long));
static_assert(__is_same(decltype(Sum(1)), double));

int main() {
    Same(42);
    Wider(1);
    Sum(2);
}
