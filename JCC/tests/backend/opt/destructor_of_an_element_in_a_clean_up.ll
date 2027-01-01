; not interpreted: clean-ups
; Where the object of a destructor in a clean-up is: an element of an array in the function's own slot, one of an array elsewhere, and, in code
; that is never reached, an address made of itself. (The element's operands were read as if it were a pointer's, and the search did not end.)
; count 0: = alloca
; count 1: call void @destroy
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
define i64 @use(ptr %far, i64 %at) personality ptr @__CxxFrameHandler3 {
  %o = alloca [2 x i64], align 8
  %call = load volatile ptr, ptr @made
  %first = getelementptr inbounds [2 x i64], ptr %o, i64 0, i64 1
  %h = call i64 %call(i64 1)
  store i64 %h, ptr %first
  %r = invoke i64 %call(i64 2) to label %next unwind label %clean
next:
  %r2 = invoke i64 %call(i64 2) to label %done unwind label %clean2
done:
  %v = load i64, ptr %first
  %s = add i64 %v, %r
  %s2 = add i64 %s, %r2
  ret i64 %s2
clean:
  %pad = cleanuppad within none []
  call void @destroy(ptr %first) [ "funclet"(token %pad) ]
  cleanupret from %pad unwind to caller
clean2:
  %pad2 = cleanuppad within none []
  %other = getelementptr inbounds [2 x i64], ptr %far, i64 %at, i64 1
  call void @destroy(ptr %other) [ "funclet"(token %pad2) ]
  cleanupret from %pad2 unwind to caller
never:
  %pad3 = cleanuppad within none []
  %itself = getelementptr i8, ptr %itself, i64 8
  call void @destroy(ptr %itself) [ "funclet"(token %pad3) ]
  cleanupret from %pad3 unwind to caller
}
@far = global [4 x i64] zeroinitializer
define i32 @main() {
  %s = call i64 @use(ptr @far, i64 1)
  %d = sub i64 %s, 128
  %e = trunc i64 %d to i32
  ret i32 %e
}
