// What the release's profile is recorded on besides our own sources (pgo.py): the kinds of C++ those do not have. Containers
// of classes, virtual functions, lambdas, variadic and constrained templates, exceptions, and loops for the optimizer. It is
// compiled, never run. Compiled from pgo_training.h's image, as a module of Unreal is from its precompiled header's.
#include "pgo_training.h"

template <class... Ts> struct Overload : Ts... {
    using Ts::operator()...;
};

template <class T, class F> auto map_all(const std::vector<T>& in, F f) {
    std::vector<decltype(f(in[0]))> out;
    out.reserve(in.size());
    for (const T& x : in) out.push_back(f(x));
    return out;
}

template <class T> concept Number = std::is_arithmetic_v<T>;

class Shape {
public:
    virtual ~Shape() = default;
    virtual double area() const = 0;
    virtual std::string name() const { return "shape"; }
};

template <Number T> class Square final : public Shape {
    T side;

public:
    explicit Square(T s) : side(s) {}
    double area() const override { return static_cast<double>(side * side); }
};

template <Number T> class Circle final : public Shape {
    T radius;

public:
    explicit Circle(T r) : radius(r) {}
    double area() const override { return 3.14159 * static_cast<double>(radius) * static_cast<double>(radius); }
    std::string name() const override { return "circle"; }
};

class Pool {
    std::mutex mutex;
    std::condition_variable wake;
    std::queue<std::function<void()>> jobs;
    std::vector<std::thread> threads;
    bool stop = false;

    void run() {
        for (;;) {
            std::function<void()> job;
            {
                std::unique_lock lock(mutex);
                wake.wait(lock, [&] { return stop || !jobs.empty(); });
                if (stop && jobs.empty()) return;
                job = std::move(jobs.front());
                jobs.pop();
            }
            job();
        }
    }

public:
    explicit Pool(int count) {
        for (int i = 0; i < count; ++i) threads.emplace_back([this] { run(); });
    }
    ~Pool() {
        {
            std::lock_guard lock(mutex);
            stop = true;
        }
        wake.notify_all();
        for (std::thread& t : threads) t.join();
    }
    void add(std::function<void()> job) {
        std::lock_guard lock(mutex);
        jobs.push(std::move(job));
        wake.notify_one();
    }
};

template <Number T> struct Kit {
    struct Item {
        T key;
        std::string name;
        std::vector<T> parts;
        bool operator<(const Item& o) const { return key < o.key; }
        bool operator==(const Item& o) const { return key == o.key && name == o.name && parts == o.parts; }
    };

    static std::map<std::string, Item> index(const std::vector<Item>& items) {
        std::map<std::string, Item> out;
        for (const Item& i : items) out.emplace(i.name, i);
        return out;
    }

    static std::unordered_map<T, std::vector<Item>> group(std::vector<Item> items) {
        std::sort(items.begin(), items.end());
        std::unordered_map<T, std::vector<Item>> out;
        for (Item& i : items) out[i.key].push_back(std::move(i));
        return out;
    }

    static double total(T size) {
        std::vector<std::unique_ptr<Shape>> shapes;
        shapes.push_back(std::make_unique<Square<T>>(size));
        shapes.push_back(std::make_unique<Circle<T>>(size));
        return std::accumulate(shapes.begin(), shapes.end(), 0.0, [](double sum, const auto& s) { return sum + s->area(); });
    }

    static std::string text(const std::variant<T, std::string, std::vector<T>>& value) {
        return std::visit(Overload{[](T x) { return std::to_string(x); }, [](const std::string& s) { return s; },
                                   [](const std::vector<T>& v) {
                                       std::string all;
                                       for (const std::string& s : map_all(v, [](T x) { return std::format("{}", x); })) all += s + ", ";
                                       return all;
                                   }},
                          value);
    }

    static std::optional<T> largest_even(std::span<const T> values) {
        std::optional<T> best;
        for (T x : values | std::views::filter([](T x) { return static_cast<int>(x) % 2 == 0; })) {
            if (!best || x > *best) best = x;
        }
        return best;
    }

    static T read(const std::string& line) {
        std::istringstream in(line);
        T value = {};
        if (!(in >> value)) throw std::runtime_error("no number in: " + line);
        return value;
    }

    static T read_or(const std::string& line, T other) {
        try {
            return read(line);
        } catch (const std::exception& e) {
            std::cerr << e.what() << '\n';
            return other;
        }
    }

    static void blur(const std::vector<T>& in, std::vector<T>& out, int width, int height) {
        for (int y = 1; y + 1 < height; ++y) {
            for (int x = 1; x + 1 < width; ++x) {
                T sum = 0;
                for (int j = -1; j <= 1; ++j) {
                    for (int i = -1; i <= 1; ++i) sum += in[(y + j) * width + x + i];
                }
                out[y * width + x] = static_cast<T>(sum / 9);
            }
        }
    }

    static T dot(const T* a, const T* b, size_t count) {
        T sum = 0;
        for (size_t i = 0; i < count; ++i) sum += a[i] * b[i];
        return sum;
    }

    static void multiply(const T (&a)[4][4], const T (&b)[4][4], T (&out)[4][4]) {
        for (int i = 0; i < 4; ++i) {
            for (int j = 0; j < 4; ++j) out[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] + a[i][2] * b[2][j] + a[i][3] * b[3][j];
        }
    }
};

template struct Kit<short>;
template struct Kit<int>;
template struct Kit<unsigned>;
template struct Kit<long long>;
template struct Kit<unsigned long long>;
template struct Kit<float>;
template struct Kit<double>;

unsigned hash_bytes(const void* data, size_t size) {
    unsigned hash = 2166136261u;
    for (const unsigned char* at = static_cast<const unsigned char*>(data); size-- != 0; ++at) hash = (hash ^ *at) * 16777619u;
    return hash;
}

int count_words(const std::string& text) {
    std::set<std::string> seen;
    const std::regex word("[A-Za-z]+");
    for (std::sregex_iterator at(text.begin(), text.end(), word), end; at != end; ++at) seen.insert(at->str());
    return static_cast<int>(seen.size());
}

void run_all(int count) {
    Pool pool(4);
    std::atomic<int> done = 0;
    for (int i = 0; i < count; ++i) pool.add([&done, i] { done += count_words(std::to_string(i)); });
}
