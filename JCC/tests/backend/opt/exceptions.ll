; not interpreted: the interpreter does not unwind
; A function that throws is copied into a try block: its calls unwind to the handler there. What cannot throw
; needs no handler.
; gone: define .*@middle
; count 1: = catchswitch
; count 1: invoke
target triple = "x86_64-pc-windows-msvc"
%T = type { ptr, ptr, [3 x i8] }
%C = type { i32, i32, i32, i32, i32, i32, i32 }
%CA = type { i32, [1 x i32] }
%TI = type { i32, i32, i32, i32 }
@__ImageBase = external dso_local constant i8
@"??_R0H@8" = linkonce_odr global %T { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }
@"??_7type_info@@6B@" = external constant ptr
@ct = linkonce_odr unnamed_addr constant %C { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }
@cta = linkonce_odr unnamed_addr constant %CA { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @ct to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }
@ti = linkonce_odr unnamed_addr constant %TI { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @cta to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }

define internal void @throws(i32 %v) noinline {
  %x = alloca i32
  store i32 %v, ptr %x
  call void @_CxxThrowException(ptr %x, ptr @ti)
  unreachable
}
define internal i32 @middle(i32 %v) {
  %c = icmp sgt i32 %v, 3
  br i1 %c, label %t, label %f
t:
  call void @throws(i32 %v)
  ret i32 1
f:
  ret i32 0
}
define internal i32 @quiet(i32 %v) nounwind noinline {
  %r = add i32 %v, 1
  ret i32 %r
}
define i32 @main() personality ptr @__CxxFrameHandler3 {
  %e = alloca i32
  %q = invoke i32 @quiet(i32 4) to label %next unwind label %first
next:
  %r = invoke i32 @middle(i32 %q) to label %done unwind label %dispatch
done:
  ret i32 9
first:
  %cs1 = catchswitch within none [label %h1] unwind to caller
h1:
  %p1 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  catchret from %p1 to label %done
dispatch:
  %cs = catchswitch within none [label %handler] unwind to caller
handler:
  %p = catchpad within %cs [ptr @"??_R0H@8", i32 0, ptr %e]
  %v = load i32, ptr %e
  catchret from %p to label %after
after:
  %z = sub i32 %v, 5
  ret i32 %z
}
declare void @_CxxThrowException(ptr, ptr)
declare i32 @__CxxFrameHandler3(...)
