; expect: 0
; A double with zeroes above it, seen as four floats: its upper half is the second float, which stays when a float is put into
; the third or the fourth. (With SSE4.1, where one instruction makes a float, another and zeroes. vector_test.py, seed 7.)
target triple = "x86_64-pc-windows-msvc"
@d = global double 3.7
@f = global float 1.5

define i64 @third(double %d, float %f) #0 {
  %n = fadd double %d, 1.0
  %v = insertelement <2 x double> zeroinitializer, double %n, i64 0
  %s = bitcast <2 x double> %v to <4 x float>
  %t = insertelement <4 x float> %s, float %f, i64 2
  %w = bitcast <4 x float> %t to <2 x i64>
  %a = extractelement <2 x i64> %w, i64 0
  %b = extractelement <2 x i64> %w, i64 1
  %r = xor i64 %a, %b
  ret i64 %r
}

define i64 @fourth(double %d, ptr %f) #0 {
  %n = fadd double %d, 1.0
  %v = insertelement <2 x double> zeroinitializer, double %n, i64 0
  %s = bitcast <2 x double> %v to <4 x float>
  %g = load float, ptr %f
  %t = insertelement <4 x float> %s, float %g, i64 3
  %w = bitcast <4 x float> %t to <2 x i64>
  %a = extractelement <2 x i64> %w, i64 0
  %b = extractelement <2 x i64> %w, i64 1
  %r = xor i64 %a, %b
  ret i64 %r
}

; The same with floats only, where the zeroes are there.
define i64 @floats(float %d, float %f) #0 {
  %n = fadd float %d, 1.0
  %v = insertelement <4 x float> zeroinitializer, float %n, i64 0
  %t = insertelement <4 x float> %v, float %f, i64 2
  %w = bitcast <4 x float> %t to <2 x i64>
  %a = extractelement <2 x i64> %w, i64 0
  %b = extractelement <2 x i64> %w, i64 1
  %r = xor i64 %a, %b
  ret i64 %r
}

define i32 @main() {
  %d = load double, ptr @d
  %f = load float, ptr @f
  %a = call i64 @third(double %d, float %f)
  %n = fadd double %d, 1.0
  %n.i = bitcast double %n to i64
  %f.i = bitcast float %f to i32
  %f.l = zext i32 %f.i to i64
  %a.want = xor i64 %n.i, %f.l
  %a.bad = icmp ne i64 %a, %a.want
  %b = call i64 @fourth(double %d, ptr @f)
  %f.h = shl i64 %f.l, 32
  %b.want = xor i64 %n.i, %f.h
  %b.bad = icmp ne i64 %b, %b.want
  %d.f = fptrunc double %d to float
  %c = call i64 @floats(float %d.f, float %f)
  %m = fadd float %d.f, 1.0
  %m.i = bitcast float %m to i32
  %m.l = zext i32 %m.i to i64
  %c.want = xor i64 %m.l, %f.l
  %c.bad = icmp ne i64 %c, %c.want
  %x = zext i1 %a.bad to i32
  %y = select i1 %b.bad, i32 2, i32 0
  %z = select i1 %c.bad, i32 4, i32 0
  %xy = or i32 %x, %y
  %r = or i32 %xy, %z
  ret i32 %r
}

attributes #0 = { noinline nounwind "target-features"="+sse4.1,+ssse3,+sse3" }
