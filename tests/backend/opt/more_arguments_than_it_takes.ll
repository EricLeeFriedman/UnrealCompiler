; A function that takes `...` and never asks for it is copied into its callers like any other; one that asks is called.
; gone: call ptr \(ptr, \.\.\.\) @pick
; want: call i32 \(i32, \.\.\.\) @second
target triple = "x86_64-pc-windows-msvc"
declare void @llvm.va_start.p0(ptr)
define linkonce_odr ptr @pick(ptr %p, ...) {
  %v = load ptr, ptr %p
  ret ptr %v
}
define internal i32 @second(i32 %a, ...) {
  %list = alloca ptr
  call void @llvm.va_start.p0(ptr %list)
  %at = load ptr, ptr %list
  %next = getelementptr i8, ptr %at, i64 8
  %b = load i32, ptr %next
  %r = add i32 %a, %b
  ret i32 %r
}
define internal i32 @reads(ptr %object) noinline {
  %slot = alloca ptr
  store ptr %object, ptr %slot
  %p = call ptr (ptr, ...) @pick(ptr %slot, ptr %slot, double 2.0)
  %v = load i32, ptr %p
  ret i32 %v
}
define i32 @main() {
  %n = alloca i32
  store volatile i32 40, ptr %n
  %a = call i32 @reads(ptr %n)
  %b = call i32 (i32, ...) @second(i32 %a, i32 100, i32 2)
  %r = xor i32 %b, 42
  ret i32 %r
}
