
extern "C" {
void from_c(int);
extern int c_number;
}
namespace Takes {
using ::c_number;
using ::from_c;
extern "C" {
void from_c(int);
extern int c_number;
}
}
