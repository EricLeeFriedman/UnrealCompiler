#include <string>
#include <stdexcept>
#include <new>
#include <exception>
#include <memory>
#include <typeinfo>
#include <__verbose_abort>
extern "C" int printf(const char*, ...);
extern "C" void* memcpy(void*, const void*, __SIZE_TYPE__);
extern "C" void* malloc(__SIZE_TYPE__); extern "C" void free(void*); extern "C" __SIZE_TYPE__ strlen(const char*); extern "C" void abort();
template class std::basic_string<char>;
namespace std { inline namespace __1 {
void __libcpp_verbose_abort(const char* f, ...) noexcept { printf("abort: %s\n", f); abort(); }
} }
static const char* dup(const char* s) { __SIZE_TYPE__ n = strlen(s) + 1; char* p = (char*)malloc(n); memcpy(p, s, n); return p; }
namespace std {
exception::~exception() noexcept {}
const char* exception::what() const noexcept { return "std::exception"; }
bad_exception::~bad_exception() noexcept {}
const char* bad_exception::what() const noexcept { return "std::bad_exception"; }
bad_alloc::bad_alloc() noexcept {} bad_alloc::~bad_alloc() noexcept {} const char* bad_alloc::what() const noexcept { return "std::bad_alloc"; }
bad_array_new_length::bad_array_new_length() noexcept {} bad_array_new_length::~bad_array_new_length() noexcept {} const char* bad_array_new_length::what() const noexcept { return "bad_array_new_length"; }
__libcpp_refstring::__libcpp_refstring(const char* s) : __imp_(dup(s)) {}
__libcpp_refstring::__libcpp_refstring(const __libcpp_refstring& o) noexcept : __imp_(dup(o.__imp_)) {}
__libcpp_refstring& __libcpp_refstring::operator=(const __libcpp_refstring& o) noexcept { __imp_ = dup(o.__imp_); return *this; }
__libcpp_refstring::~__libcpp_refstring() {}
logic_error::logic_error(const string& s) : __imp_(s.c_str()) {} logic_error::logic_error(const char* s) : __imp_(s) {}
logic_error::logic_error(const logic_error& o) noexcept : exception(o), __imp_(o.__imp_) {} logic_error& logic_error::operator=(const logic_error& o) noexcept { __imp_ = o.__imp_; return *this; }
logic_error::~logic_error() noexcept {} const char* logic_error::what() const noexcept { return __imp_.c_str(); }
runtime_error::runtime_error(const string& s) : __imp_(s.c_str()) {} runtime_error::runtime_error(const char* s) : __imp_(s) {}
runtime_error::runtime_error(const runtime_error& o) noexcept : exception(o), __imp_(o.__imp_) {} runtime_error& runtime_error::operator=(const runtime_error& o) noexcept { __imp_ = o.__imp_; return *this; }
runtime_error::~runtime_error() noexcept {} const char* runtime_error::what() const noexcept { return __imp_.c_str(); }
domain_error::~domain_error() noexcept {} invalid_argument::~invalid_argument() noexcept {} length_error::~length_error() noexcept {} out_of_range::~out_of_range() noexcept {}
range_error::~range_error() noexcept {} overflow_error::~overflow_error() noexcept {} underflow_error::~underflow_error() noexcept {}
}
#include <variant>
#include <optional>
#include <functional>
#include <any>
#include <expected>
extern "C" int snprintf(char*, __SIZE_TYPE__, const char*, ...);
namespace std {
const char* bad_variant_access::what() const noexcept { return "bad_variant_access"; }
bad_optional_access::~bad_optional_access() noexcept {} const char* bad_optional_access::what() const noexcept { return "bad_optional_access"; }
inline namespace __1 {
bad_function_call::~bad_function_call() noexcept {}
__shared_count::~__shared_count() {}
__shared_weak_count::~__shared_weak_count() {}
const void* __shared_weak_count::__get_deleter(const type_info&) const noexcept { return nullptr; }
void __shared_weak_count::__release_weak() noexcept { if (__shared_weak_owners_ == 0 || --__shared_weak_owners_ == -1) __on_zero_shared_weak(); }
__shared_weak_count* __shared_weak_count::lock() noexcept { if (__shared_owners_ == -1) return nullptr; ++__shared_owners_; return this; }
static string num(const char* f, long long v) { char b[64]; snprintf(b, 64, f, v); return b; }
string to_string(int v) { return num("%lld", v); }
string to_string(long v) { return num("%lld", v); }
string to_string(long long v) { return num("%lld", v); }
string to_string(unsigned v) { return num("%lld", v); }
string to_string(unsigned long v) { return num("%lld", v); }
string to_string(unsigned long long v) { return num("%llu", (long long)v); }
} }
namespace std { inline namespace __1 {
size_t __next_prime(size_t n) { if (n <= 2) return n; for (;; ++n) { bool p = n % 2; for (size_t d = 3; p && d * d <= n; d += 2) p = n % d; if (p) return n; } }
} }
#include <algorithm>
namespace std { inline namespace __1 {
template <class C, class It> void __sort(It first, It last, C comp) { for (It i = first; i != last; ++i) for (It j = i; j != first && (*j < *(j - 1)); --j) { auto t = *j; *j = *(j - 1); *(j - 1) = t; } }
#define S(T) template void __sort<__less<T, T>&, T*>(T*, T*, __less<T, T>&);
S(char) S(int) S(unsigned) S(long) S(long long) S(unsigned long long) S(float) S(double) S(signed char) S(unsigned char) S(short) S(unsigned short) S(wchar_t)
#undef S
} }
#include <exception>
namespace std { exception_ptr current_exception() noexcept { return {}; } void rethrow_exception(exception_ptr) { abort(); } exception_ptr::~exception_ptr() noexcept {} exception_ptr::exception_ptr(const exception_ptr& o) noexcept : __ptr_(o.__ptr_) {} }
#include <format>
#include <charconv>
namespace std { inline namespace __1 {
bad_weak_ptr::~bad_weak_ptr() noexcept {} const char* bad_weak_ptr::what() const noexcept { return "bad_weak_ptr"; }
to_chars_result to_chars(char* f, char*, float) { return {f, {}}; } to_chars_result to_chars(char* f, char*, double) { return {f, {}}; } to_chars_result to_chars(char* f, char*, long double) { return {f, {}}; }
to_chars_result to_chars(char* f, char*, float, chars_format) { return {f, {}}; } to_chars_result to_chars(char* f, char*, double, chars_format) { return {f, {}}; } to_chars_result to_chars(char* f, char*, long double, chars_format) { return {f, {}}; }
to_chars_result to_chars(char* f, char*, float, chars_format, int) { return {f, {}}; } to_chars_result to_chars(char* f, char*, double, chars_format, int) { return {f, {}}; } to_chars_result to_chars(char* f, char*, long double, chars_format, int) { return {f, {}}; }
} }
void* operator new(decltype(sizeof 0) n, std::align_val_t, const std::nothrow_t&) noexcept { return malloc(n); }
void use_wide_format() { unsigned __int128 a = 1; __int128 b = -1; (void)std::format("{} {:x} {:b}", a, b, a); }
#include <any>
#include <typeinfo>
namespace std {
bad_cast::bad_cast() noexcept {} bad_cast::~bad_cast() noexcept {} const char* bad_cast::what() const noexcept { return "std::bad_cast"; }
const char* bad_any_cast::what() const noexcept { return "bad any cast"; }
}
