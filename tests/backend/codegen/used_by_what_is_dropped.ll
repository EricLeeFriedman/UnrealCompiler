; A comparison, a load, a sum or an atomic used by something that nothing uses, and by a phi, a store or a branch: what is left of their
; uses is not what was seen last. The exit status is the check that failed.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

@number = internal global i32 5, align 4

define internal i64 @compared(i32 %n, i32 %limit) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %before = phi i1 [ false, %entry ], [ %less, %loop ]
  %next = add i32 %i, 1
  %less = icmp ult i32 %i, %limit
  %unused = select i1 %less, i32 3, i32 4
  %more = icmp ult i32 %next, %n
  br i1 %more, label %loop, label %done
done:
  %r = zext i1 %before to i64
  ret i64 %r
}

define internal i32 @loaded(i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %before = phi i32 [ 9, %entry ], [ %v, %loop ]
  %next = add i32 %i, 1
  %v = load i32, ptr @number, align 4
  %unused = add i32 %v, %n
  %more = icmp ult i32 %next, %n
  br i1 %more, label %loop, label %done
done:
  ret i32 %before
}

define internal i32 @masked(i32 %n, i32 %bits) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %before = phi i32 [ 9, %entry ], [ %v, %loop ]
  %next = add i32 %i, 1
  %v = and i32 %bits, 6
  %unused = icmp eq i32 %v, 0
  %more = icmp ult i32 %next, %n
  br i1 %more, label %loop, label %done
done:
  ret i32 %before
}

define internal i32 @updated(ptr %p, i32 %n) noinline {
  %v = load i32, ptr %p, align 4
  %sum = add i32 %v, %n
  store i32 %sum, ptr %p, align 4
  %unused = add i32 %sum, 1
  ret i32 %n
}

define internal i32 @counted(ptr %p) noinline {
  %was = atomicrmw sub ptr %p, i32 1 seq_cst, align 4
  %last = icmp eq i32 %was, 1
  %unused = add i32 %was, 1
  br i1 %last, label %yes, label %no
yes:
  ret i32 1
no:
  ret i32 0
}

define i32 @main() {
  %a = call i64 @compared(i32 3, i32 2)
  %a.ok = icmp eq i64 %a, 1
  br i1 %a.ok, label %second, label %bad1
second:
  %b = call i64 @compared(i32 3, i32 1)
  %b.ok = icmp eq i64 %b, 0
  br i1 %b.ok, label %third, label %bad2
third:
  %c = call i32 @loaded(i32 2)
  %c.ok = icmp eq i32 %c, 5
  br i1 %c.ok, label %fourth, label %bad3
fourth:
  %d = call i32 @masked(i32 2, i32 13)
  %d.ok = icmp eq i32 %d, 4
  br i1 %d.ok, label %fifth, label %bad4
fifth:
  %e = call i32 @updated(ptr @number, i32 -4)
  %e.now = load volatile i32, ptr @number, align 4
  %e.ok = icmp eq i32 %e.now, 1
  br i1 %e.ok, label %sixth, label %bad5
sixth:
  %f = call i32 @counted(ptr @number)
  %f.ok = icmp eq i32 %f, 1
  br i1 %f.ok, label %good, label %bad6
good:
  ret i32 0
bad1:
  ret i32 1
bad2:
  ret i32 2
bad3:
  ret i32 3
bad4:
  ret i32 4
bad5:
  ret i32 5
bad6:
  ret i32 6
}
