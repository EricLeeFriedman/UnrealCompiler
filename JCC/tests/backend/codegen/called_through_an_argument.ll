; expect: 0
; Where to go is read through what arrived in the register of an argument: that steps aside only when the register is wanted,
; and not to where another argument is.
target triple = "x86_64-pc-windows-msvc"
define internal i32 @four(i32 %a, ptr %b, i32 %c, ptr %d) {
  %x = load i32, ptr %b
  %y = load ptr, ptr %d
  %z = icmp eq ptr %y, null
  %w = select i1 %z, i32 100, i32 0
  %s = add i32 %a, %x
  %t = mul i32 %s, %c
  %r = add i32 %t, %w
  ret i32 %r
}
define internal i32 @three(ptr %a, ptr %b, i32 %c) {
  %x = load i32, ptr %a
  %y = load i32, ptr %b
  %s = shl i32 %x, 4
  %t = add i32 %s, %y
  %r = sub i32 %t, %c
  ret i32 %r
}
define internal i32 @bound(ptr %p, i32 %b) noinline {
  %a = getelementptr i8, ptr %p, i64 24
  %x = load ptr, ptr %a
  %d = getelementptr i8, ptr %p, i64 32
  %fn = load ptr, ptr %d
  %l = getelementptr i8, ptr %p, i64 16
  %r = tail call i32 %fn(ptr %x, ptr %l, i32 %b)
  ret i32 %r
}
define internal i32 @stays(i32 %a, i32 %b, i32 %c, i32 %d, ptr %p) noinline {
  %q = load ptr, ptr %p
  %s = add i32 %a, %b
  %e = getelementptr i8, ptr %q, i64 40
  %fn = load ptr, ptr %e
  %l = getelementptr i8, ptr %q, i64 16
  %r = call i32 %fn(i32 %s, ptr %l, i32 %b, ptr %q)
  %r2 = add i32 %r, 1
  ret i32 %r2
}
define i32 @main() {
  %o = alloca [6 x ptr], align 16
  store ptr null, ptr %o
  %n = getelementptr i8, ptr %o, i64 16
  store i32 5, ptr %n
  %m = alloca i32
  store i32 2, ptr %m
  %a = getelementptr i8, ptr %o, i64 24
  store ptr %m, ptr %a
  %b = getelementptr i8, ptr %o, i64 32
  store ptr @three, ptr %b
  %c = getelementptr i8, ptr %o, i64 40
  store ptr @four, ptr %c
  %h = alloca ptr
  store ptr %o, ptr %h
  %x = call i32 @bound(ptr %o, i32 7)
  %y = call i32 @stays(i32 1, i32 3, i32 0, i32 0, ptr %h)
  %x0 = xor i32 %x, 30
  %y0 = xor i32 %y, 128
  %r = or i32 %x0, %y0
  ret i32 %r
}
