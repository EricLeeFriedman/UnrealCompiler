; A slot whose address goes elsewhere only later is still as it was after a call that comes before; not after one that comes
; after it, nor before it in a loop that comes back. And the library's functions for numbers write nothing.
; gone: call void @wrong
; count 2: load i32, ptr %v[0-9]*, align 4
; count 1: call double @cos
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@place = internal global ptr null
@other = internal global i32 5
declare double @cos(double)

define internal void @wrong(i32 %x) noinline {
  store volatile i32 %x, ptr @other
  ret void
}
; Changes whatever was given out.
define internal void @change() noinline {
  %p = load volatile ptr, ptr @place
  %n = icmp eq ptr %p, null
  br i1 %n, label %end, label %write
write:
  %x = load volatile i32, ptr %p
  %y = add i32 %x, 100
  store volatile i32 %y, ptr %p
  br label %end
end:
  ret void
}
define internal i32 @before() noinline {
  %s = alloca [2 x i32], align 8
  store i32 7, ptr %s, align 4
  call void @change()
  %a = load i32, ptr %s, align 4
  %same = icmp eq i32 %a, 7
  br i1 %same, label %good, label %bad
bad:
  call void @wrong(i32 1)
  br label %good
good:
  store volatile ptr %s, ptr @place
  call void @change()
  %b = load i32, ptr %s, align 4
  store volatile ptr null, ptr @place
  ret i32 %b
}
; The second time around it is known elsewhere.
define internal i32 @around(i32 %times) noinline {
entry:
  %s = alloca [2 x i32], align 8
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %n, %loop ]
  %t = phi i32 [ 0, %entry ], [ %u, %loop ]
  store i32 3, ptr %s, align 4
  call void @change()
  %a = load i32, ptr %s, align 4
  %u = add i32 %t, %a
  store volatile ptr %s, ptr @place
  %n = add i32 %i, 1
  %e = icmp eq i32 %n, %times
  br i1 %e, label %end, label %loop
end:
  store volatile ptr null, ptr @place
  ret i32 %u
}
; What cos is called for twice is the same, and what is in memory stays known.
define internal i32 @numbers(double %x, ptr %p) noinline {
  store i32 11, ptr %p, align 4
  %a = call double @cos(double %x)
  %b = call double @cos(double %x)
  %unused = call double @cos(double 3.0)
  %m = load i32, ptr %p, align 4
  %same = icmp eq i32 %m, 11
  %alike = fcmp oeq double %a, %b
  %one = fcmp oeq double %a, 1.0
  %x1 = and i1 %same, %alike
  %x2 = and i1 %x1, %one
  %r = zext i1 %x2 to i32
  ret i32 %r
}
define i32 @main() {
  %s = alloca i32
  %a = call i32 @before()
  %b = call i32 @around(i32 3)
  %c = call i32 @numbers(double 0.0, ptr %s)
  %b1 = mul i32 %b, 1000
  %c1 = mul i32 %c, 1000000
  %t = add i32 %a, %b1
  %u = add i32 %t, %c1
  %bad = icmp ne i32 %u, 1209107
  %r = zext i1 %bad to i32
  ret i32 %r
}
