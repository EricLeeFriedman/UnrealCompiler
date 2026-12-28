; What every call passes to a function that only this module can call is known in it. Not when one call passes something else,
; when its address is taken, or when a call makes a copy to pass.
; count 1: = mul i32
; want: @flag.*\n.*\n  %v\d+ = add i32 %v1, 1\n
; count 1: store i32 9
target triple = "x86_64-pc-windows-msvc"

@pointer = global ptr @taken
@seven = internal constant i32 7

define internal i32 @flag(i32 %x, i1 %also, ptr %none) noinline {
  br i1 %also, label %more, label %test
more:
  %m = mul i32 %x, %x
  ret i32 %m
test:
  %n = icmp eq ptr %none, null
  br i1 %n, label %one, label %two
one:
  %a = add i32 %x, 1
  ret i32 %a
two:
  %l = load i32, ptr %none
  ret i32 %l
}
define internal i32 @either(i32 %x, i32 %by) noinline {
  %m = mul i32 %x, %by
  ret i32 %m
}
define internal i32 @taken(i32 %x) noinline {
  %a = xor i32 %x, 5
  ret i32 %a
}
; (Only the copy is written to.)
define internal i32 @copy(ptr byval(i32) align 4 %p) noinline {
  store i32 9, ptr %p
  %a = load volatile i32, ptr %p
  ret i32 %a
}
define internal double @scaled(double %x, double %by) noinline {
  %m = fmul double %x, %by
  ret double %m
}
define i32 @main() {
  %a = call i32 @flag(i32 1, i1 false, ptr null)
  %b = call i32 @flag(i32 2, i1 false, ptr null)
  %c = call i32 @either(i32 3, i32 4)
  %d = call i32 @either(i32 3, i32 5)
  %e = call i32 @taken(i32 1)
  %f = load volatile ptr, ptr @pointer
  %g = call i32 %f(i32 2)
  %h = call i32 @copy(ptr byval(i32) align 4 @seven)
  %i = load volatile i32, ptr @seven
  %j = call double @scaled(double 2.0, double 0.5)
  %k = call double @scaled(double 4.0, double 5.0e-1)
  %s1 = add i32 %a, %b
  %s2 = add i32 %s1, %c
  %s3 = add i32 %s2, %d
  %s4 = add i32 %s3, %e
  %s5 = add i32 %s4, %g
  %s6 = add i32 %s5, %h
  %s7 = add i32 %s6, %i
  %s8 = fadd double %j, %k
  %s9 = fptosi double %s8 to i32
  %s = add i32 %s7, %s9
  ; 2 + 3 + 12 + 15 + 4 + 7 + 9 + 7 + 3
  %t = icmp ne i32 %s, 62
  %r = zext i1 %t to i32
  ret i32 %r
}
