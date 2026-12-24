; A class passed by address through small functions ends as the numbers in it.
; gone: alloca
; gone: call
; gone: define .*@add
; want: define i32 @main\(\) \{\nb0:\n  ret i32 0\n\}
target triple = "x86_64-pc-windows-msvc"
%P = type { i32, i32 }

define linkonce_odr void @set(ptr %p, i32 %a, i32 %b) {
  store i32 %a, ptr %p
  %q = getelementptr inbounds i8, ptr %p, i64 4
  store i32 %b, ptr %q
  ret void
}
define linkonce_odr i32 @add(ptr %p) {
  %this = alloca ptr
  store ptr %p, ptr %this
  %t = load ptr, ptr %this
  %a = load i32, ptr %t
  %q = getelementptr inbounds %P, ptr %t, i32 0, i32 1
  %b = load i32, ptr %q
  %r = add i32 %a, %b
  ret i32 %r
}
define i32 @main() {
  %x = alloca %P
  %y = alloca %P
  call void @set(ptr %x, i32 40, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %y, ptr align 4 %x, i64 8, i1 false)
  %r = call i32 @add(ptr %y)
  %ok = icmp eq i32 %r, 42
  br i1 %ok, label %good, label %bad
good:
  ret i32 0
bad:
  ret i32 1
}
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
