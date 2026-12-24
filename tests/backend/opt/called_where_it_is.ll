; A function whose address is in a register that passes nothing is called there. (call rbx, or another register that calls keep.)
; bytes 0: ffd0
; bytes 4: ffd3
target triple = "x86_64-pc-windows-msvc"
@step = global ptr @add
@sum = global i32 0
define i32 @add(i32 %n) {
  %s = load i32, ptr @sum
  %t = add i32 %s, %n
  store i32 %t, ptr @sum
  ret i32 %t
}
define i32 @many() noinline {
  %f = load ptr, ptr @step
  %a = call i32 %f(i32 1)
  %b = call i32 %f(i32 2)
  %c = call i32 %f(i32 3)
  %d = call i32 %f(i32 4)
  %e = add i32 %d, 1
  ret i32 %e
}
define i32 @main() {
  %r = call i32 @many()
  %e = sub i32 %r, 11
  ret i32 %e
}
