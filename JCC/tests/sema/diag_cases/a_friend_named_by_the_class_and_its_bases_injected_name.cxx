// "friend class Self::Base;" names the base, by the injected-class-name found in Self (absl::HashState does).
template <class H> struct Combines {
    static int combine(H state) { return H::run(state); }
};
class State : public Combines<State> {
    friend class State::Combines;
    static int run(State state) { return state.v; }
    int v = 3;
};
struct Other {
    static int f() {
        State state;
        return State::run(state);  // error
    }
};
int use() { State state; return Combines<State>::combine(state) + Other::f(); }
