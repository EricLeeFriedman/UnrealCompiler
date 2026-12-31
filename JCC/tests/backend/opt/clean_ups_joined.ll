; not interpreted: clean-ups
; A clean-up that goes on to another, which nothing else leads to, is one with it. The one that a second call also unwinds to stays.
; count 2: = cleanuppad
; count 3: call void @release
; count 2: cleanupret
target triple = "x86_64-pc-windows-msvc"
@released = global i64 0
declare i32 @__CxxFrameHandler3(...)
define void @release(ptr %p) noinline {
  %v = load i64, ptr %p
  store volatile i64 %v, ptr @released
  ret void
}
@work = global ptr @made
define i64 @made(i64 %n) {
  ret i64 %n
}
define void @use(ptr %p) noinline personality ptr @__CxxFrameHandler3 {
  %w = load volatile ptr, ptr @work
  %a = invoke i64 %w(i64 1) to label %two unwind label %last
two:
  %b = invoke i64 %w(i64 %a) to label %done unwind label %first
done:
  ret void
first:
  %pad1 = cleanuppad within none []
  %p1 = getelementptr i8, ptr %p, i64 16
  call void @release(ptr %p1) [ "funclet"(token %pad1) ]
  cleanupret from %pad1 unwind label %second
second:
  %pad2 = cleanuppad within none []
  %p2 = getelementptr i8, ptr %p, i64 8
  call void @release(ptr %p2) [ "funclet"(token %pad2) ]
  cleanupret from %pad2 unwind label %last
last:
  %pad3 = cleanuppad within none []
  call void @release(ptr %p) [ "funclet"(token %pad3) ]
  cleanupret from %pad3 unwind to caller
}
define i32 @main() {
  %o = alloca [3 x i64]
  call void @use(ptr %o)
  ret i32 0
}
