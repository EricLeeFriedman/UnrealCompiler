; Half of a vector that is wanted twice over is loaded for that, when the vector is wanted whole as well: `movddup` is no
; more than a load. Not when something may have written there in between. An index times a small number that cannot be cut
; off has zeroes above it, so its sign need not be looked at; and zero is not put where there is zero already.
; count 3: load <2 x double>, ptr %v
; count 1: insertelement <4 x float>
; gone: sext
; want: zext i32
target triple = "x86_64-pc-windows-msvc"

@a = internal global [2 x double] [double 2.0, double 3.0], align 16
@table = internal global [40 x float] zeroinitializer, align 16

define <2 x double> @products(ptr %p) noinline {
  %v = load <2 x double>, ptr %p, align 16
  %x = shufflevector <2 x double> %v, <2 x double> undef, <2 x i32> <i32 0, i32 0>
  %y = shufflevector <2 x double> %v, <2 x double> undef, <2 x i32> <i32 1, i32 1>
  %m = fmul <2 x double> %v, %x
  %n = fmul <2 x double> %v, %y
  %s = fsub <2 x double> %n, %m
  ret <2 x double> %s
}
define <2 x double> @written(ptr %p, ptr %q) noinline {
  %v = load <2 x double>, ptr %p, align 16
  store <2 x double> <double 7.0, double 8.0>, ptr %q, align 16
  %x = shufflevector <2 x double> %v, <2 x double> undef, <2 x i32> <i32 0, i32 0>
  %m = fmul <2 x double> %v, %x
  ret <2 x double> %m
}
define ptr @place(ptr %p) noinline {
  %b = load i8, ptr %p
  %w = zext i8 %b to i32
  %i = mul nsw i32 %w, 12
  %j = add nsw i32 %i, 4
  %l = sext i32 %j to i64
  %at = getelementptr float, ptr @table, i64 %l
  ret ptr %at
}
define <4 x float> @one(float %a) noinline {
  %x = insertelement <4 x float> zeroinitializer, float %a, i32 0
  %y = insertelement <4 x float> %x, float 0.0, i32 2
  ret <4 x float> %y
}
define i32 @main() {
  %r = call <2 x double> @products(ptr @a)
  %s = call <2 x double> @written(ptr @a, ptr @a)
  %byte = alloca i8
  store i8 3, ptr %byte
  %at = call ptr @place(ptr %byte)
  %x = icmp eq ptr %at, getelementptr inbounds ([40 x float], ptr @table, i64 1, i64 0)
  %o = call <4 x float> @one(float 5.0)
  %rs = fcmp oeq <2 x double> %r, <double 2.0, double 3.0>
  %ss = fcmp oeq <2 x double> %s, <double 4.0, double 6.0>
  %os = fcmp oeq <4 x float> %o, <float 5.0, float 0.0, float 0.0, float 0.0>
  %two = and <2 x i1> %rs, %ss
  %twos = bitcast <2 x i1> %two to i2
  %fours = bitcast <4 x i1> %os to i4
  %y = icmp eq i2 %twos, -1
  %z = icmp eq i4 %fours, -1
  %xy = and i1 %x, %y
  %all = and i1 %xy, %z
  %e = select i1 %all, i32 0, i32 1
  ret i32 %e
}
