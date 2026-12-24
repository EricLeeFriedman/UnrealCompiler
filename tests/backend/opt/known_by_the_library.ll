; What is known of the C library: a square root is an instruction, also when a float's is asked for as a double's; the length
; of a string that is written in the program is a number, but not of one that may change or that has no end.
; gone: call .*@sqrt
; gone: call .*@fabs
; want: call double @llvm.fabs.f64
; count 2: call i64 @strlen
; count 1: call double @llvm.sqrt.f64
; count 2: call float @llvm.sqrt.f32
; gone: call i64 @wcslen
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@narrow = private constant [6 x i8] c"seven\00"
@wide = linkonce_odr constant [5 x i16] [i16 256, i16 1, i16 2, i16 0, i16 9]
@changes = internal global [4 x i8] c"abc\00"
@endless = internal constant [2 x i8] c"xy"
@after = internal constant [2 x i8] zeroinitializer

declare double @sqrt(double)
declare double @fabs(double)
declare dllimport float @sqrtf(float)
declare i64 @strlen(ptr)
declare dllimport i64 @wcslen(ptr)

define internal double @root(double %x) noinline {
  %p = call double @fabs(double %x)
  %r = call double @sqrt(double %p)
  ret double %r
}
define internal float @root.f(float %x) noinline {
  %r = call float @sqrtf(float %x)
  ret float %r
}
define internal float @root.through(float %x) noinline {
  %d = fpext float %x to double
  %r = call double @sqrt(double %d)
  %f = fptrunc double %r to float
  ret float %f
}
define internal i64 @known(i1 %which) noinline {
  %a = call i64 @strlen(ptr @narrow)
  %p = getelementptr i8, ptr @narrow, i64 2
  %b = call i64 @strlen(ptr %p)
  %c = call i64 @wcslen(ptr @wide)
  %b1 = mul i64 %b, 10
  %c1 = mul i64 %c, 100
  %s = add i64 %a, %b1
  %t = add i64 %s, %c1
  %one = select i1 %which, ptr @narrow, ptr %p
  %d = call i64 @strlen(ptr %one)
  %d1 = mul i64 %d, 1000
  %u = add i64 %t, %d1
  ret i64 %u
}
define internal i64 @unknown(i1 %never) noinline {
  store volatile i8 0, ptr getelementptr (i8, ptr @changes, i64 1)
  %a = call i64 @strlen(ptr @changes)
  br i1 %never, label %no, label %end
no:
  %b = call i64 @strlen(ptr @endless)
  ret i64 %b
end:
  ret i64 %a
}
define i32 @main() {
  %a = call double @root(double -2.250000e+00)
  %b = call float @root.f(float 6.250000e+00)
  %c = call float @root.through(float 2.000000e+00)
  %n = call i64 @known(i1 true)
  %m = call i64 @known(i1 false)
  %u = call i64 @unknown(i1 false)
  %m1 = mul i64 %m, 1000
  %n.m = add i64 %n, %m1
  %a1 = fcmp une double %a, 1.500000e+00
  %b1 = fcmp une float %b, 2.500000e+00
  %c1 = bitcast float %c to i32
  %c2 = icmp ne i32 %c1, 1068827891
  %n1 = icmp ne i64 %n.m, 3340335
  %u1 = icmp ne i64 %u, 1
  %x1 = or i1 %a1, %b1
  %x2 = or i1 %x1, %c2
  %x3 = or i1 %x2, %n1
  %x4 = or i1 %x3, %u1
  %r = zext i1 %x4 to i32
  ret i32 %r
}
