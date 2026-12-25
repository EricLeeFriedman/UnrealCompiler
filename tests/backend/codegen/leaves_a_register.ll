; expect: 0
; optimized bytes 1: 48896c2420
; optimized bytes 1: 488b442420
; A table that the first loops of a function use all the time, and a second loop that only passes it by, with a call in it and more
; numbers than there are registers that calls keep. There it leaves its register to one of those, and is in the frame.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@table = internal global [8 x i64] [i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7, i64 8], align 16
@steps = internal global [7 x i64] [i64 3, i64 4, i64 5, i64 6, i64 7, i64 8, i64 9], align 16

define internal i64 @mixed(i64 %a, i64 %b) noinline {
  %r = xor i64 %a, %b
  ret i64 %r
}

define i64 @sums(ptr %t, i64 %count, ptr %steps) noinline {
entry:
  br label %outer
outer:
  %i = phi i64 [ 0, %entry ], [ %i.n, %outer.end ]
  %s = phi i64 [ 0, %entry ], [ %s.n, %outer.end ]
  br label %inner
inner:
  %j = phi i64 [ 0, %outer ], [ %j.n, %inner ]
  %s1 = phi i64 [ %s, %outer ], [ %s.n, %inner ]
  %at = add i64 %i, %j
  %m = and i64 %at, 7
  %p = getelementptr i64, ptr %t, i64 %m
  %v = load volatile i64, ptr %p, align 8
  %s.n = call i64 @mixed(i64 %s1, i64 %v)
  store volatile i64 %v, ptr %p, align 8
  %j.n = add i64 %j, 1
  %more = icmp ult i64 %j.n, %count
  br i1 %more, label %inner, label %outer.end
outer.end:
  %i.n = add i64 %i, 1
  %again = icmp ult i64 %i.n, %count
  br i1 %again, label %outer, label %numbers
numbers:
  %at0 = getelementptr i64, ptr %steps, i64 0
  %x0 = load volatile i64, ptr %at0, align 8
  %at1 = getelementptr i64, ptr %steps, i64 1
  %x1 = load volatile i64, ptr %at1, align 8
  %at2 = getelementptr i64, ptr %steps, i64 2
  %x2 = load volatile i64, ptr %at2, align 8
  %at3 = getelementptr i64, ptr %steps, i64 3
  %x3 = load volatile i64, ptr %at3, align 8
  %at4 = getelementptr i64, ptr %steps, i64 4
  %x4 = load volatile i64, ptr %at4, align 8
  %at5 = getelementptr i64, ptr %steps, i64 5
  %x5 = load volatile i64, ptr %at5, align 8
  %at6 = getelementptr i64, ptr %steps, i64 6
  %x6 = load volatile i64, ptr %at6, align 8
  br label %second
second:
  %k = phi i64 [ 0, %numbers ], [ %k.n, %second ]
  %r = phi i64 [ %s.n, %numbers ], [ %r7, %second ]
  %c0 = call i64 @mixed(i64 %r, i64 %x0)
  %r1 = add i64 %c0, %k
  %c1 = call i64 @mixed(i64 %r1, i64 %x1)
  %r2 = add i64 %c1, %k
  %c2 = call i64 @mixed(i64 %r2, i64 %x2)
  %r3 = add i64 %c2, %k
  %c3 = call i64 @mixed(i64 %r3, i64 %x3)
  %r4 = add i64 %c3, %k
  %c4 = call i64 @mixed(i64 %r4, i64 %x4)
  %r5 = add i64 %c4, %k
  %c5 = call i64 @mixed(i64 %r5, i64 %x5)
  %r6 = add i64 %c5, %k
  %c6 = call i64 @mixed(i64 %r6, i64 %x6)
  %r7 = add i64 %c6, %k
  %k.n = add i64 %k, 1
  %on = icmp ult i64 %k.n, %x0
  br i1 %on, label %second, label %end
end:
  %last = load i64, ptr %t, align 8
  %sum = add i64 %r7, %last
  ret i64 %sum
}

define i32 @main() {
  %r = call i64 @sums(ptr @table, i64 5, ptr @steps)
  %bad = icmp ne i64 %r, 37
  %code = zext i1 %bad to i32
  ret i32 %code
}
