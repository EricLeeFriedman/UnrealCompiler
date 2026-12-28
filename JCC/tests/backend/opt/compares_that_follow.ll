; What a branch has found out answers the compares after it: the opposite one, one with the operands turned around, one of
; the same number with another constant.
; gone: call void @wrong
; want: call void @perhaps
; count 1: icmp eq i32 .*, 77
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@numbers = internal global [6 x i32] [i32 5, i32 -5, i32 0, i32 77, i32 2147483647, i32 -2147483648]
@place = internal global ptr @numbers
@failed = internal global i32 0
@seen = internal global i32 0

define internal void @wrong() noinline {
  store volatile i32 1, ptr @failed
  ret void
}
define internal void @perhaps() noinline {
  %s = load volatile i32, ptr @seen
  %t = add i32 %s, 1
  store volatile i32 %t, ptr @seen
  ret void
}

define internal void @look(i32 %x, i32 %y, ptr %p) noinline {
entry:
  %some = icmp ne ptr %p, null
  br i1 %some, label %there, label %range
there:
  %none = icmp eq ptr %p, null
  br i1 %none, label %bad1, label %range
bad1:
  call void @wrong()
  br label %range
range:
  %low = icmp slt i32 %x, 10
  br i1 %low, label %less, label %more
less:
  ; Below 10 is below 12, is not 50, and is not more than 9; whether it is below 3 is not known.
  %a = icmp sge i32 %x, 12
  br i1 %a, label %bad2, label %less2
bad2:
  call void @wrong()
  br label %less2
less2:
  %b = icmp eq i32 %x, 50
  br i1 %b, label %bad3, label %less3
bad3:
  call void @wrong()
  br label %less3
less3:
  %c = icmp sgt i32 %x, 9
  br i1 %c, label %bad4, label %less4
bad4:
  call void @wrong()
  br label %less4
less4:
  %d = icmp slt i32 %x, 3
  br i1 %d, label %open1, label %order
open1:
  call void @perhaps()
  br label %order
more:
  ; Not below 10 with the sign: without the sign it is not below 10 either, and may be 77.
  %e = icmp ult i32 %x, 10
  br i1 %e, label %bad5, label %more2
bad5:
  call void @wrong()
  br label %more2
more2:
  %f = icmp eq i32 %x, 77
  br i1 %f, label %open2, label %order
open2:
  call void @perhaps()
  br label %order
order:
  %g = icmp ult i32 %x, %y
  br i1 %g, label %below, label %done
below:
  %h = icmp ule i32 %y, %x
  br i1 %h, label %bad6, label %below2
bad6:
  call void @wrong()
  br label %below2
below2:
  %i = icmp eq i32 %y, %x
  br i1 %i, label %bad7, label %below3
bad7:
  call void @wrong()
  br label %below3
below3:
  ; (With the sign it is another question.)
  %j = icmp slt i32 %x, %y
  br i1 %j, label %done, label %open3
open3:
  call void @perhaps()
  br label %done
done:
  ret void
}

define dso_local i32 @main() {
entry:
  br label %outer
outer:
  %i = phi i64 [ 0, %entry ], [ %i2, %next ]
  br label %inner
inner:
  %k = phi i64 [ 0, %outer ], [ %k2, %inner ]
  %pi = getelementptr inbounds [6 x i32], ptr @numbers, i64 0, i64 %i
  %pk = getelementptr inbounds [6 x i32], ptr @numbers, i64 0, i64 %k
  %x = load volatile i32, ptr %pi
  %y = load volatile i32, ptr %pk
  %p = load volatile ptr, ptr @place
  call void @look(i32 %x, i32 %y, ptr %p)
  %k2 = add i64 %k, 1
  %more = icmp ult i64 %k2, 6
  br i1 %more, label %inner, label %next
next:
  %i2 = add i64 %i, 1
  %again = icmp ult i64 %i2, 6
  br i1 %again, label %outer, label %done
done:
  %f = load volatile i32, ptr @failed
  ; Below 3: three numbers of six, six times. 77: six times. Below without the sign and not with it: 4 numbers
  ; that are not negative, each with the two that are.
  %s = load volatile i32, ptr @seen
  %off = sub i32 %s, 32
  %r = or i32 %f, %off
  ret i32 %r
}
