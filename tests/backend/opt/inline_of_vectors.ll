; A function that is mostly about vectors may be half as large again as another and is copied into its callers: what goes in and out of
; it by memory is in registers then. One of the same length on single numbers is not.
; gone: call <2 x double> @vectors\(
; count 2: call double @numbers\(
target triple = "x86_64-pc-windows-msvc"

define internal <2 x double> @vectors(<2 x double> %a, <2 x double> %b, i32 %n) {
entry:
  %c = icmp sgt i32 %n, 0
  br i1 %c, label %yes, label %no
yes:
  %x0 = fadd <2 x double> %a, %b
  %x1 = fmul <2 x double> %b, %x0
  %x2 = fadd <2 x double> %x0, %x1
  %x3 = fmul <2 x double> %x1, %x2
  %x4 = fadd <2 x double> %x2, %x3
  %x5 = fmul <2 x double> %x3, %x4
  %x6 = fadd <2 x double> %x4, %x5
  %x7 = fmul <2 x double> %x5, %x6
  %x8 = fadd <2 x double> %x6, %x7
  %x9 = fmul <2 x double> %x7, %x8
  %x10 = fadd <2 x double> %x8, %x9
  %x11 = fmul <2 x double> %x9, %x10
  %x12 = fadd <2 x double> %x10, %x11
  %x13 = fmul <2 x double> %x11, %x12
  %x14 = fadd <2 x double> %x12, %x13
  %x15 = fmul <2 x double> %x13, %x14
  %x16 = fadd <2 x double> %x14, %x15
  %x17 = fmul <2 x double> %x15, %x16
  %x18 = fadd <2 x double> %x16, %x17
  %x19 = fmul <2 x double> %x17, %x18
  %x20 = fadd <2 x double> %x18, %x19
  %x21 = fmul <2 x double> %x19, %x20
  %x22 = fadd <2 x double> %x20, %x21
  %x23 = fmul <2 x double> %x21, %x22
  %x24 = fadd <2 x double> %x22, %x23
  %x25 = fmul <2 x double> %x23, %x24
  %x26 = fadd <2 x double> %x24, %x25
  %x27 = fmul <2 x double> %x25, %x26
  %x28 = fadd <2 x double> %x26, %x27
  %x29 = fmul <2 x double> %x27, %x28
  %x30 = fadd <2 x double> %x28, %x29
  %x31 = fmul <2 x double> %x29, %x30
  %x32 = fadd <2 x double> %x30, %x31
  %x33 = fmul <2 x double> %x31, %x32
  %x34 = fadd <2 x double> %x32, %x33
  %x35 = fmul <2 x double> %x33, %x34
  %x36 = fadd <2 x double> %x34, %x35
  %x37 = fmul <2 x double> %x35, %x36
  %x38 = fadd <2 x double> %x36, %x37
  %x39 = fmul <2 x double> %x37, %x38
  %x40 = fadd <2 x double> %x38, %x39
  %x41 = fmul <2 x double> %x39, %x40
  %x42 = fadd <2 x double> %x40, %x41
  %x43 = fmul <2 x double> %x41, %x42
  %x44 = fadd <2 x double> %x42, %x43
  %x45 = fmul <2 x double> %x43, %x44
  %x46 = fadd <2 x double> %x44, %x45
  %x47 = fmul <2 x double> %x45, %x46
  %x48 = fadd <2 x double> %x46, %x47
  %x49 = fmul <2 x double> %x47, %x48
  %x50 = fadd <2 x double> %x48, %x49
  %x51 = fmul <2 x double> %x49, %x50
  %x52 = fadd <2 x double> %x50, %x51
  %x53 = fmul <2 x double> %x51, %x52
  %x54 = fadd <2 x double> %x52, %x53
  %x55 = fmul <2 x double> %x53, %x54
  ret <2 x double> %x55
no:
  ret <2 x double> %a
}

define <2 x double> @vectors_first(<2 x double> %a, <2 x double> %b, i32 %n) noinline {
  %r = call <2 x double> @vectors(<2 x double> %a, <2 x double> %b, i32 %n)
  ret <2 x double> %r
}

define <2 x double> @vectors_second(<2 x double> %a, <2 x double> %b, i32 %n) noinline {
  %r = call <2 x double> @vectors(<2 x double> %b, <2 x double> %a, i32 %n)
  ret <2 x double> %r
}

define internal double @numbers(double %a, double %b, i32 %n) {
entry:
  %c = icmp sgt i32 %n, 0
  br i1 %c, label %yes, label %no
yes:
  %x0 = fadd double %a, %b
  %x1 = fmul double %b, %x0
  %x2 = fadd double %x0, %x1
  %x3 = fmul double %x1, %x2
  %x4 = fadd double %x2, %x3
  %x5 = fmul double %x3, %x4
  %x6 = fadd double %x4, %x5
  %x7 = fmul double %x5, %x6
  %x8 = fadd double %x6, %x7
  %x9 = fmul double %x7, %x8
  %x10 = fadd double %x8, %x9
  %x11 = fmul double %x9, %x10
  %x12 = fadd double %x10, %x11
  %x13 = fmul double %x11, %x12
  %x14 = fadd double %x12, %x13
  %x15 = fmul double %x13, %x14
  %x16 = fadd double %x14, %x15
  %x17 = fmul double %x15, %x16
  %x18 = fadd double %x16, %x17
  %x19 = fmul double %x17, %x18
  %x20 = fadd double %x18, %x19
  %x21 = fmul double %x19, %x20
  %x22 = fadd double %x20, %x21
  %x23 = fmul double %x21, %x22
  %x24 = fadd double %x22, %x23
  %x25 = fmul double %x23, %x24
  %x26 = fadd double %x24, %x25
  %x27 = fmul double %x25, %x26
  %x28 = fadd double %x26, %x27
  %x29 = fmul double %x27, %x28
  %x30 = fadd double %x28, %x29
  %x31 = fmul double %x29, %x30
  %x32 = fadd double %x30, %x31
  %x33 = fmul double %x31, %x32
  %x34 = fadd double %x32, %x33
  %x35 = fmul double %x33, %x34
  %x36 = fadd double %x34, %x35
  %x37 = fmul double %x35, %x36
  %x38 = fadd double %x36, %x37
  %x39 = fmul double %x37, %x38
  %x40 = fadd double %x38, %x39
  %x41 = fmul double %x39, %x40
  %x42 = fadd double %x40, %x41
  %x43 = fmul double %x41, %x42
  %x44 = fadd double %x42, %x43
  %x45 = fmul double %x43, %x44
  %x46 = fadd double %x44, %x45
  %x47 = fmul double %x45, %x46
  %x48 = fadd double %x46, %x47
  %x49 = fmul double %x47, %x48
  %x50 = fadd double %x48, %x49
  %x51 = fmul double %x49, %x50
  %x52 = fadd double %x50, %x51
  %x53 = fmul double %x51, %x52
  %x54 = fadd double %x52, %x53
  %x55 = fmul double %x53, %x54
  ret double %x55
no:
  ret double %a
}

define double @numbers_first(double %a, double %b, i32 %n) noinline {
  %r = call double @numbers(double %a, double %b, i32 %n)
  ret double %r
}

define double @numbers_second(double %a, double %b, i32 %n) noinline {
  %r = call double @numbers(double %b, double %a, i32 %n)
  ret double %r
}

define i32 @main() {
  %v = call <2 x double> @vectors_first(<2 x double> <double 0.5, double 0.25>, <2 x double> <double 0.25, double 0.5>, i32 0)
  %w = call <2 x double> @vectors_second(<2 x double> <double 0.5, double 0.25>, <2 x double> <double 0.25, double 0.5>, i32 1)
  %p = call double @numbers_first(double 0.25, double 0.5, i32 1)
  %q = call double @numbers_second(double 0.5, double 0.25, i32 1)
  %a = extractelement <2 x double> %v, i64 0
  %b = extractelement <2 x double> %w, i64 0
  %e1 = fcmp une double %a, 0.5
  %e2 = fcmp une double %b, %p
  %e3 = fcmp une double %p, %q
  %f1 = or i1 %e1, %e2
  %f2 = or i1 %f1, %e3
  %r = zext i1 %f2 to i32
  ret i32 %r
}
