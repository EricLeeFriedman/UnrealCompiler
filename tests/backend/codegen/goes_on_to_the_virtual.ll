; expect: 0
; What a pointer to a virtual member function points to: three instructions, and every argument register as it came.
; bytes 0: 488b01488b4010ffe0
target triple = "x86_64-pc-windows-msvc"
@table = internal constant [3 x ptr] [ptr null, ptr @one, ptr @two]
define void @thunk(ptr %this, ...) "thunk" {
  %table = load ptr, ptr %this, align 8
  %place = getelementptr i8, ptr %table, i64 16
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}
; This one does more, so it keeps them in memory meanwhile.
define internal void @counts(ptr %this, ...) "thunk" {
  %table = load ptr, ptr %this, align 8
  %count = getelementptr i8, ptr %this, i64 8
  %n = load i64, ptr %count
  %m = add i64 %n, 1
  store i64 %m, ptr %count
  %place = getelementptr i8, ptr %table, i64 8
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}
define internal i32 @one(ptr %this, i32 %a, double %b, i64 %c, i32 %d) {
  %x = fptosi double %b to i32
  %y = trunc i64 %c to i32
  %s = add i32 %a, %x
  %t = mul i32 %s, %y
  %u = sub i32 %t, %d
  ret i32 %u
}
define internal double @two(ptr %this, double %a, i32 %b, double %c, double %d) {
  %p = getelementptr i8, ptr %this, i64 8
  %n = load i64, ptr %p
  %m = sitofp i64 %n to double
  %x = sitofp i32 %b to double
  %s = fadd double %a, %x
  %t = fmul double %s, %c
  %u = fsub double %t, %d
  %r = fadd double %u, %m
  ret double %r
}
define i32 @main() {
  %object = alloca { ptr, i64 }
  store ptr @table, ptr %object
  %count = getelementptr i8, ptr %object, i64 8
  store i64 0, ptr %count
  %f = load volatile ptr, ptr @to_thunk
  %g = load volatile ptr, ptr @to_counts
  ; (3 + 4) * 5 - 6
  %i = call i32 %g(ptr %object, i32 3, double 4.0, i64 5, i32 6)
  ; (1.5 + 2) * 4 - 3 + 1
  %d = call double %f(ptr %object, double 1.5, i32 2, double 4.0, double 3.0)
  %e = fptosi double %d to i32
  %x = xor i32 %i, 29
  %y = xor i32 %e, 12
  %r = or i32 %x, %y
  ret i32 %r
}
@to_thunk = internal global ptr @thunk
@to_counts = internal global ptr @counts
