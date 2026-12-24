; not interpreted: clean-ups
; A noexcept destructor is copied into a clean-up without its own pad, and the object it is of needs no place in memory.
; gone: call void @destroy
; gone: alloca
; count 2: = cleanuppad
; count 2: call void @release
target triple = "x86_64-pc-windows-msvc"
@released = global i64 0
@made = global ptr @make
declare i32 @__CxxFrameHandler3(...)
declare void @abort()
define linkonce_odr void @__std_terminate() noinline {
  call void @abort()
  unreachable
}
define internal i64 @make(i64 %n) {
  %n1 = add i64 %n, 41
  ret i64 %n1
}
define void @release(i64 %h) noinline {
  store volatile i64 %h, ptr @released
  ret void
}
define internal void @destroy(ptr %this) personality ptr @__CxxFrameHandler3 {
  %h = load i64, ptr %this
  %is = icmp ne i64 %h, 0
  br i1 %is, label %held, label %done
held:
  %call = load volatile ptr, ptr @made
  %h1 = invoke i64 %call(i64 %h) to label %next unwind label %ends
next:
  call void @release(i64 %h1)
  br label %done
done:
  ret void
ends:
  %pad = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %pad) ]
  unreachable
}
define i64 @use() personality ptr @__CxxFrameHandler3 {
  %o = alloca i64, align 8
  %call = load volatile ptr, ptr @made
  %h = call i64 %call(i64 1)
  store i64 %h, ptr %o
  %r = invoke i64 %call(i64 2) to label %done unwind label %clean
done:
  %v = load i64, ptr %o
  %s = add i64 %v, %r
  ret i64 %s
clean:
  %pad = cleanuppad within none []
  call void @destroy(ptr %o) [ "funclet"(token %pad) ]
  cleanupret from %pad unwind to caller
}
define i32 @main() {
  %s = call i64 @use()
  %d = sub i64 %s, 85
  %e = trunc i64 %d to i32
  ret i32 %e
}
