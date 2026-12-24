; not interpreted: clean-ups
; A clean-up works out where a member is from where the object is, which is all that is kept in the frame for it.
; count 2: = getelementptr inbounds i8, ptr %v1, i64 8
; count 2: = getelementptr inbounds i8, ptr %v1, i64 16
target triple = "x86_64-pc-windows-msvc"
@calls = global i64 0
@made = global ptr @make
declare i32 @__CxxFrameHandler3(...)
define internal void @make(ptr %member) {
  %a = ptrtoint ptr %member to i64
  %n = load volatile i64, ptr @calls
  %n1 = add i64 %n, %a
  store volatile i64 %n1, ptr @calls
  ret void
}
define internal void @unmake(ptr %member) nounwind noinline {
  store volatile i64 0, ptr %member
  ret void
}
define internal void @construct(ptr %this) noinline personality ptr @__CxxFrameHandler3 {
  %call = load volatile ptr, ptr @made
  %m1 = getelementptr inbounds i8, ptr %this, i64 8
  call void %call(ptr %m1)
  %m2 = getelementptr inbounds i8, ptr %this, i64 16
  invoke void %call(ptr %m2) to label %next unwind label %clean1
next:
  invoke void %call(ptr %this) to label %done unwind label %clean2
done:
  ret void
clean2:
  %pad2 = cleanuppad within none []
  call void @unmake(ptr %m2) [ "funclet"(token %pad2) ]
  cleanupret from %pad2 unwind label %clean1
clean1:
  %pad1 = cleanuppad within none []
  call void @unmake(ptr %m1) [ "funclet"(token %pad1) ]
  cleanupret from %pad1 unwind to caller
}
define i32 @main() {
  %o = alloca [3 x i64], align 8
  call void @construct(ptr %o)
  %a = ptrtoint ptr %o to i64
  %t = mul i64 %a, 3
  %n = load volatile i64, ptr @calls
  %d = sub i64 %n, %t
  %r = sub i64 %d, 24
  %e = trunc i64 %r to i32
  ret i32 %e
}
