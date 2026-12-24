; expect: 0
; A number that is changed where it is in memory takes one instruction; one that is needed elsewhere too, or that something
; else may write in between, does not.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@numbers = internal global [8 x i32] zeroinitializer, align 16
@bytes = internal global [8 x i8] zeroinitializer, align 16
@shorts = internal global [8 x i16] zeroinitializer, align 16
@longs = internal global [8 x i64] zeroinitializer, align 16
@table = internal global [4 x [16 x i32]] zeroinitializer, align 16

define internal void @constants(ptr %p, i64 %i) noinline {
  %a = getelementptr inbounds i32, ptr %p, i64 %i
  %x = load i32, ptr %a, align 4
  %y = add i32 %x, 1000
  store i32 %y, ptr %a, align 4
  %b = getelementptr inbounds i8, ptr @bytes, i64 %i
  %xb = load i8, ptr %b, align 1
  %yb = or i8 %xb, -127
  store i8 %yb, ptr %b, align 1
  %c = getelementptr inbounds i16, ptr @shorts, i64 %i
  %xc = load i16, ptr %c, align 2
  %yc = xor i16 %xc, -4660
  store i16 %yc, ptr %c, align 2
  %d = getelementptr inbounds i64, ptr @longs, i64 %i
  %xd = load i64, ptr %d, align 8
  %yd = sub i64 %xd, 5
  store i64 %yd, ptr %d, align 8
  ret void
}

define internal void @values(i64 %i, i32 %n, i8 %nb, i16 %ns, i64 %nl) noinline {
  %a = getelementptr inbounds i32, ptr @numbers, i64 %i
  %x = load i32, ptr %a, align 4
  %y = sub i32 %x, %n
  store i32 %y, ptr %a, align 4
  %b = getelementptr inbounds i8, ptr @bytes, i64 %i
  %xb = load i8, ptr %b, align 1
  %yb = add i8 %nb, %xb
  store i8 %yb, ptr %b, align 1
  %c = getelementptr inbounds i16, ptr @shorts, i64 %i
  %xc = load i16, ptr %c, align 2
  %yc = and i16 %xc, %ns
  store i16 %yc, ptr %c, align 2
  %d = getelementptr inbounds i64, ptr @longs, i64 %i
  %xd = load i64, ptr %d, align 8
  %yd = xor i64 %nl, %xd
  store i64 %yd, ptr %d, align 8
  ret void
}

; What it is taken from is not where it goes back to in memory; the old number is needed; another store may be to the same place; both operands are loaded.
define internal i32 @others(ptr %p, ptr %q) noinline {
  %x = load i32, ptr %p, align 4
  %y = sub i32 100, %x
  store i32 %y, ptr %p, align 4
  %x2 = load i32, ptr %p, align 4
  %y2 = add i32 %x2, 7
  store i32 %y2, ptr %p, align 4
  %x3 = load i32, ptr %p, align 4
  store i32 9, ptr %q, align 4
  %y3 = add i32 %x3, 1
  store i32 %y3, ptr %p, align 4
  %x4 = load i32, ptr %p, align 4
  %z4 = load i32, ptr %q, align 4
  %y4 = add i32 %x4, %z4
  store i32 %y4, ptr %p, align 4
  %x5 = load i32, ptr %q, align 4
  %z5 = load i32, ptr %p, align 4
  %y5 = sub i32 %x5, %z5
  store i32 %y5, ptr %p, align 4
  %r = add i32 %x2, %x
  ret i32 %r
}

; An address of three parts, in a loop in a loop.
define internal void @counts(i32 %n) noinline {
entry:
  %rows = alloca [4 x [16 x i32]], align 16
  call void @llvm.memset.p0.i64(ptr align 16 %rows, i8 0, i64 256, i1 false)
  br label %outer
outer:
  %row = phi i64 [ 0, %entry ], [ %row.next, %outer.end ]
  br label %inner
inner:
  %k = phi i64 [ 0, %outer ], [ %k.next, %inner ]
  %at = getelementptr inbounds [4 x [16 x i32]], ptr %rows, i64 0, i64 %row
  %cell = getelementptr inbounds [16 x i32], ptr %at, i64 0, i64 %k
  %old = load i32, ptr %cell, align 4
  %new = add i32 %old, %n
  store i32 %new, ptr %cell, align 4
  %k.next = add i64 %k, 1
  %more = icmp ult i64 %k.next, 16
  br i1 %more, label %inner, label %outer.end
outer.end:
  %row.next = add i64 %row, 1
  %again = icmp ult i64 %row.next, 4
  br i1 %again, label %outer, label %done
done:
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 @table, ptr align 16 %rows, i64 256, i1 false)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

define i32 @main() {
  call void @constants(ptr @numbers, i64 1)
  call void @values(i64 1, i32 3, i8 5, i16 -3856, i64 16)
  call void @counts(i32 6)
  %a = load i32, ptr getelementptr inbounds ([8 x i32], ptr @numbers, i64 0, i64 1), align 4
  %a.ok = icmp eq i32 %a, 997
  %b = load i8, ptr getelementptr inbounds ([8 x i8], ptr @bytes, i64 0, i64 1), align 1
  %b.ok = icmp eq i8 %b, -122
  %c = load i16, ptr getelementptr inbounds ([8 x i16], ptr @shorts, i64 0, i64 1), align 2
  %c.ok = icmp eq i16 %c, -8000
  %d = load i64, ptr getelementptr inbounds ([8 x i64], ptr @longs, i64 0, i64 1), align 8
  %d.ok = icmp eq i64 %d, -21
  %t = load i32, ptr getelementptr inbounds ([4 x [16 x i32]], ptr @table, i64 0, i64 3, i64 15), align 4
  %t.ok = icmp eq i32 %t, 6
  store i32 30, ptr @numbers, align 4
  %o = call i32 @others(ptr @numbers, ptr getelementptr inbounds ([8 x i32], ptr @numbers, i64 0, i64 5))
  %o.ok = icmp eq i32 %o, 100
  %p = load i32, ptr @numbers, align 4
  %p.ok = icmp eq i32 %p, -78
  store i32 30, ptr @numbers, align 4
  %s = call i32 @others(ptr @numbers, ptr @numbers)
  %s.ok = icmp eq i32 %s, 100
  %q = load i32, ptr @numbers, align 4
  %q.ok = icmp eq i32 %q, 0
  %1 = and i1 %a.ok, %b.ok
  %2 = and i1 %1, %c.ok
  %3 = and i1 %2, %d.ok
  %4 = and i1 %3, %t.ok
  %5 = and i1 %4, %o.ok
  %6 = and i1 %5, %p.ok
  %7 = and i1 %6, %s.ok
  %8 = and i1 %7, %q.ok
  %9 = xor i1 %8, true
  %10 = zext i1 %9 to i32
  ret i32 %10
}
