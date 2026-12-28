; A member some way into an object is not in a variable that ends before it: an object that began before the variable would not be
; the one the address is of. So a write to the member leaves what is known of the variable, also for a loop.
; count 4: load
target triple = "x86_64-pc-windows-msvc"
@current = global ptr null
@this_thread = thread_local global ptr null
@pair = global [2 x ptr] zeroinitializer
@object = global [6 x i64] zeroinitializer
declare ptr @llvm.threadlocal.address.p0(ptr)
define i64 @twice_through(i64 %x) noinline {
  %a = load ptr, ptr @current
  %m = getelementptr inbounds i8, ptr %a, i64 16
  store i64 %x, ptr %m
  %b = load ptr, ptr @current
  %n = getelementptr inbounds i8, ptr %b, i64 24
  store i64 7, ptr %n
  %c = load ptr, ptr @current
  %d = ptrtoint ptr %c to i64
  %e = ptrtoint ptr %a to i64
  %f = sub i64 %d, %e
  ret i64 %f
}
define i64 @of_the_thread(i64 %x) noinline {
  %t = call ptr @llvm.threadlocal.address.p0(ptr @this_thread)
  %a = load ptr, ptr %t
  %m = getelementptr inbounds { i64, [2 x i32], i64 }, ptr %a, i64 0, i32 1, i64 0
  store i64 %x, ptr %m
  %b = load ptr, ptr %t
  %v = load i64, ptr %b
  ret i64 %v
}
; (The first bytes of an object may be the variable, and so may those of an address that says nothing.)
define i64 @the_first(ptr %p) noinline {
  store ptr null, ptr @pair
  store i64 9, ptr %p
  %n = getelementptr i8, ptr %p, i64 8
  store i64 9, ptr %n
  %b = load i64, ptr @pair
  ret i64 %b
}
define i32 @main() {
  store ptr @object, ptr @current
  %t = call ptr @llvm.threadlocal.address.p0(ptr @this_thread)
  store ptr @object, ptr %t
  %a = call i64 @twice_through(i64 5)
  %b = call i64 @of_the_thread(i64 6)
  %c = call i64 @the_first(ptr @pair)
  %d = add i64 %a, %b
  %e = add i64 %d, %c
  %g = sub i64 %e, 9
  %r = trunc i64 %g to i32
  ret i32 %r
}
