// Stands in for clang-cl in the end-to-end test. It records exactly how it was run (arguments,
// working directory, one environment variable) in its output file and on stdout/stderr, so the
// test can check that a run through the server is indistinguishable from a direct run.
//
//   --out FILE       write the record to FILE (relative to the working directory)
//   --exit N         exit with code N
//   --spam N         write N lines alternately to stdout and stderr
//   --sleep-ms N     sleep before exiting
//   --pidfile FILE   write this process's id to FILE first
//   --coff-stamp     start FILE with a COFF header whose timestamp field is the current time
//   --unstable       append the current time to FILE, so no two runs match
//
// Test tool only: it uses the standard library freely.
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <string>
#include <thread>
#include <vector>

#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>

#include <fcntl.h>
#include <io.h>
static std::string to_utf8(const wchar_t* text) {
    int n = WideCharToMultiByte(CP_UTF8, 0, text, -1, nullptr, 0, nullptr, nullptr);
    std::string out(static_cast<size_t>(n > 0 ? n - 1 : 0), '\0');
    if (n > 1) WideCharToMultiByte(CP_UTF8, 0, text, -1, out.data(), n, nullptr, nullptr);
    return out;
}
static unsigned long current_pid() { return GetCurrentProcessId(); }
#else
#include <unistd.h>
static unsigned long current_pid() { return static_cast<unsigned long>(getpid()); }
#endif

static int run(const std::vector<std::string>& args, const std::string& env_value) {
    std::string out_path, pid_path;
    int exit_code = 0;
    long spam = 0, sleep_ms = 0;
    bool coff_stamp = false, unstable = false;
    for (size_t i = 1; i < args.size(); ++i) {
        bool more = i + 1 < args.size();
        if (args[i] == "--out" && more) out_path = args[++i];
        else if (args[i] == "--pidfile" && more) pid_path = args[++i];
        else if (args[i] == "--exit" && more) exit_code = atoi(args[++i].c_str());
        else if (args[i] == "--spam" && more) spam = atol(args[++i].c_str());
        else if (args[i] == "--sleep-ms" && more) sleep_ms = atol(args[++i].c_str());
        else if (args[i] == "--coff-stamp") coff_stamp = true;
        else if (args[i] == "--unstable") unstable = true;
    }

    if (!pid_path.empty()) {
        if (FILE* f = fopen(pid_path.c_str(), "wb")) {
            fprintf(f, "%lu", current_pid());
            fclose(f);
        }
    }

    std::error_code ec;
    auto cwd = std::filesystem::current_path(ec).generic_u8string();
    std::string record = "cwd=" + std::string(cwd.begin(), cwd.end()) + "\n";
    record += "env=" + env_value + "\n";
    for (size_t i = 1; i < args.size(); ++i) record += "arg[" + std::to_string(i) + "]=" + args[i] + "\n";

    fprintf(stdout, "fake-compiler: %zu args\n", args.size() - 1);
    fflush(stdout);
    fprintf(stderr, "fake-compiler: warning: env is '%s'\n", env_value.c_str());
    fflush(stderr);
    for (long i = 0; i < spam; ++i) {
        FILE* stream = (i & 1) ? stderr : stdout;
        fprintf(stream, "line %ld %s\n", i, "0123456789abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrstuvwxyz");
        fflush(stream);
    }

    if (!out_path.empty()) {
        FILE* f = fopen(out_path.c_str(), "wb");
        if (!f) {
            fprintf(stderr, "fake-compiler: cannot write %s\n", out_path.c_str());
            return 2;
        }
        long long now = std::chrono::steady_clock::now().time_since_epoch().count();
        if (coff_stamp) {
            // IMAGE_FILE_HEADER: Machine (x64), NumberOfSections, TimeDateStamp, then 12 more bytes.
            unsigned char header[20] = {0x64, 0x86, 1, 0};
            memcpy(header + 4, &now, 4);
            fwrite(header, 1, sizeof(header), f);
        }
        fwrite(record.data(), 1, record.size(), f);
        if (unstable) fprintf(f, "now=%lld\n", now);
        fclose(f);
    }
    if (sleep_ms > 0) std::this_thread::sleep_for(std::chrono::milliseconds(sleep_ms));
    return exit_code;
}

#ifdef _WIN32
int wmain(int argc, wchar_t** argv) {
    _setmode(_fileno(stdout), _O_BINARY);
    _setmode(_fileno(stderr), _O_BINARY);
    std::vector<std::string> args;
    for (int i = 0; i < argc; ++i) args.push_back(to_utf8(argv[i]));
    const wchar_t* env = _wgetenv(L"UCC_TEST_ENV");
    return run(args, env ? to_utf8(env) : std::string("<unset>"));
}
#else
int main(int argc, char** argv) {
    std::vector<std::string> args(argv, argv + argc);
    const char* env = getenv("UCC_TEST_ENV");
    return run(args, env ? env : "<unset>");
}
#endif
