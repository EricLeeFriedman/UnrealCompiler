; not interpreted: the interpreter does not unwind
; A 32-bit counter that indexes memory is wanted by a handler that is chosen after another one: nothing can be made in the block
; that chooses the first (a truncation of the widened counter was, and the module was refused). The exit status is 0 when the
; counter and the sum are right in the handler.
; count 2: = catchswitch
target triple = "x86_64-pc-windows-msvc"
%T = type { ptr, ptr, [3 x i8] }
%C = type { i32, i32, i32, i32, i32, i32, i32 }
%CA = type { i32, [1 x i32] }
%TI = type { i32, i32, i32, i32 }
@__ImageBase = external dso_local constant i8
@"??_R0H@8" = linkonce_odr global %T { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }
@"??_R0D@8" = linkonce_odr global %T { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".D\00" }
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
define internal void @may(i32 %v) noinline {
  %c = icmp eq i32 %v, 7
  br i1 %c, label %t, label %f
t:
  call void @throws(i32 %v)
  unreachable
f:
  ret void
}
@table = internal global [16 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15]

define internal i32 @counted(i32 %n) noinline personality ptr @__CxxFrameHandler3 {
entry:
  br label %loop
loop:
  %i = phi i32 [ 2, %entry ], [ %next, %more ]
  %sum = phi i32 [ 0, %entry ], [ %sum2, %more ]
  %wide = sext i32 %i to i64
  %at = getelementptr inbounds [16 x i32], ptr @table, i64 0, i64 %wide
  %x = load volatile i32, ptr %at
  %sum1 = add i32 %sum, %x
  invoke void @may(i32 %i) to label %more unwind label %inner
more:
  %at2 = getelementptr inbounds i8, ptr %at, i64 4
  %y = load volatile i32, ptr %at2
  %sum2 = add i32 %sum1, %y
  %next = add nsw i32 %i, 1
  %again = icmp slt i32 %next, %n
  br i1 %again, label %loop, label %done
done:
  ret i32 %sum2
inner:
  %cs1 = catchswitch within none [label %other] unwind label %outer
other:
  %p1 = catchpad within %cs1 [ptr @"??_R0D@8", i32 0, ptr null]
  invoke void @may(i32 7) [ "funclet"(token %p1) ] to label %back unwind label %outer
back:
  catchret from %p1 to label %lost
lost:
  ret i32 -1
outer:
  %seen = phi i32 [ %i, %inner ], [ 1000, %other ]
  %so.far = phi i32 [ %sum1, %inner ], [ 0, %other ]
  %cs2 = catchswitch within none [label %handler] unwind to caller
handler:
  %p2 = catchpad within %cs2 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %p2 to label %caught
caught:
  %h = mul i32 %seen, 100
  %r = add i32 %h, %so.far
  ret i32 %r
}
define i32 @main() {
  %r = call i32 @counted(i32 12)
  %z = sub i32 %r, 752
  ret i32 %z
}
declare void @_CxxThrowException(ptr, ptr)
declare i32 @__CxxFrameHandler3(...)
