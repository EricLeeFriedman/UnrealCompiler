; expect: 0
; A constant or a copy that a phi gets on one way out of a branch is written before the jump, unless its register still holds
; something that is needed on the other way, or that the phis there are given.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@count = internal global i32 0, align 4

define internal i32 @other(i32 %x) noinline {
  %n = load volatile i32, ptr @count, align 4
  %m = add i32 %n, 1
  store volatile i32 %m, ptr @count, align 4
  %r = add i32 %x, 1
  ret i32 %r
}

; A constant on one way, a call on the other.
define internal i32 @constant(i32 %a, i32 %b) noinline {
entry:
  %c = icmp slt i32 %a, %b
  br i1 %c, label %calls, label %join
calls:
  %x = call i32 @other(i32 %a)
  br label %join
join:
  %v = phi i32 [ 0, %entry ], [ %x, %calls ]
  %w = phi i32 [ 7, %entry ], [ %b, %calls ]
  %s = mul i32 %w, 100
  %r = add i32 %s, %v
  ret i32 %r
}

; The address of a variable, and a number that is a float.
define internal ptr @address(ptr %p) noinline {
entry:
  %n = getelementptr i8, ptr %p, i64 8
  %c = load i32, ptr %n
  %z = icmp ne i32 %c, 0
  br i1 %z, label %some, label %join
some:
  %d = load ptr, ptr %p
  br label %join
join:
  %v = phi ptr [ @nothing, %entry ], [ %d, %some ]
  ret ptr %v
}

define internal double @real(ptr %p, i32 %k, double %x) noinline {
entry:
  %z = icmp ne i32 %k, 0
  br i1 %z, label %some, label %join
some:
  %d = load double, ptr %p
  %e = fmul double %d, %x
  br label %join
join:
  %v = phi double [ 2.5, %entry ], [ %e, %some ]
  %r = fadd double %v, %x
  ret double %r
}

define internal i32 @both_of_these() {
  %list = alloca { ptr, i32 }
  %count = getelementptr i8, ptr %list, i64 8
  store ptr %count, ptr %list
  store i32 0, ptr %count
  %a = call ptr @address(ptr %list)
  %a0 = icmp ne ptr %a, @nothing
  store i32 3, ptr %count
  %b = call ptr @address(ptr %list)
  %b0 = icmp ne ptr %b, %count
  %x = alloca double
  store double 4.0, ptr %x
  %c = call double @real(ptr %x, i32 0, double 1.5)
  %c0 = fcmp une double %c, 4.0
  %d = call double @real(ptr %x, i32 9, double 1.5)
  %d0 = fcmp une double %d, 7.5
  %e = or i1 %a0, %b0
  %f = or i1 %c0, %d0
  %g = or i1 %e, %f
  %r = zext i1 %g to i32
  ret i32 %r
}
@nothing = internal constant [2 x i8] zeroinitializer

; What is compared may be in the register that the phi has.
define internal i32 @compared(i32 %a, i32 %b) noinline {
entry:
  %c = icmp eq i32 %a, 0
  br i1 %c, label %join, label %more
more:
  %x = mul i32 %a, 3
  %d = icmp ugt i32 %x, %b
  br i1 %d, label %calls, label %join
calls:
  %y = call i32 @other(i32 %x)
  br label %join
join:
  %v = phi i32 [ 5, %entry ], [ %b, %more ], [ %y, %calls ]
  %r = add i32 %v, 1
  ret i32 %r
}

; Both ways have phis, each given what the other's may replace.
define internal i32 @crossed(i32 %a, i32 %b, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %i1, %next ]
  %p = phi i32 [ %a, %entry ], [ %q, %next ]
  %o = phi i32 [ %b, %entry ], [ %t, %next ]
  %bit = and i32 %i, 1
  %z = icmp eq i32 %bit, 0
  br i1 %z, label %even, label %odd
even:
  %e1 = phi i32 [ %o, %loop ]
  %e2 = phi i32 [ 11, %loop ]
  %es = add i32 %e1, %e2
  br label %next
odd:
  %o1 = phi i32 [ %p, %loop ]
  %o2 = phi i32 [ %o, %loop ]
  %os = sub i32 %o1, %o2
  br label %next
next:
  %q = phi i32 [ %es, %even ], [ %os, %odd ]
  %t = phi i32 [ %p, %even ], [ 3, %odd ]
  %i1 = add i32 %i, 1
  %more = icmp slt i32 %i1, %n
  br i1 %more, label %loop, label %done
done:
  %h = mul i32 %q, 1000
  %r = add i32 %h, %t
  ret i32 %r
}

define i32 @main() {
  %c1 = call i32 @constant(i32 1, i32 2)   ; 2 + 200
  %c2 = call i32 @constant(i32 2, i32 1)   ; 700
  %d1 = call i32 @compared(i32 0, i32 9)   ; 6
  %d2 = call i32 @compared(i32 2, i32 9)   ; 10
  %d3 = call i32 @compared(i32 4, i32 9)   ; 14
  ; (10, 1): 12, 10; then 12 - 10 = 2, 3; then 3 + 11 = 14, 2
  %e = call i32 @crossed(i32 10, i32 1, i32 3)
  %f1 = icmp ne i32 %c1, 202
  %f2 = icmp ne i32 %c2, 700
  %f3 = icmp ne i32 %d1, 6
  %f4 = icmp ne i32 %d2, 10
  %f5 = icmp ne i32 %d3, 14
  %f6 = icmp ne i32 %e, 14002
  %g1 = select i1 %f1, i32 1, i32 0
  %g2 = select i1 %f2, i32 2, i32 %g1
  %g3 = select i1 %f3, i32 3, i32 %g2
  %g4 = select i1 %f4, i32 4, i32 %g3
  %g5 = select i1 %f5, i32 5, i32 %g4
  %g6 = select i1 %f6, i32 6, i32 %g5
  %h = call i32 @both_of_these()
  %h0 = icmp ne i32 %h, 0
  %g7 = select i1 %h0, i32 7, i32 %g6
  ret i32 %g7
}
