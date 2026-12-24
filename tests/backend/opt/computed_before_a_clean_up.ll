; not interpreted: clean-ups
; What both ways into a clean-up compute alike stays where it is: only phis may come before the clean-up's pad.
; want: = phi i32
; count 1: = cleanuppad
target triple = "x86_64-pc-windows-msvc"
@calls = global i32 0
@called = global ptr @may_throw
declare i32 @__CxxFrameHandler3(...)
define internal void @may_throw(i32 %by) noinline {
  %n = load volatile i32, ptr @calls
  %n1 = add i32 %n, %by
  store volatile i32 %n1, ptr @calls
  ret void
}
define i32 @f(i1 %c, i32 %x) noinline personality ptr @__CxxFrameHandler3 {
  %call = load volatile ptr, ptr @called
  br i1 %c, label %a, label %b
a:
  %a1 = mul i32 %x, 7
  invoke void %call(i32 1) to label %done unwind label %clean
b:
  %b1 = mul i32 %x, 7
  invoke void %call(i32 2) to label %done unwind label %clean
clean:
  %m = phi i32 [ %a1, %a ], [ %b1, %b ]
  %pad = cleanuppad within none []
  store volatile i32 %m, ptr @calls
  cleanupret from %pad unwind to caller
done:
  ret i32 0
}
define i32 @main() {
  %a = call i32 @f(i1 true, i32 3)
  %b = call i32 @f(i1 false, i32 4)
  %c = load volatile i32, ptr @calls
  %r = sub i32 %c, 3
  ret i32 %r
}
