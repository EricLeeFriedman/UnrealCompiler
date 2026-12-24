; A flag compared by its sign is -1 when it is set. The exit status is the check that failed.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

@seen = internal global i32 0, align 4

define internal i32 @chosen(i32 %n) noinline {
entry:
  %c = icmp eq i32 %n, 7
  br i1 %c, label %a, label %b
a:
  store volatile i32 1, ptr @seen, align 4
  br label %meet
b:
  store volatile i32 2, ptr @seen, align 4
  br label %meet
meet:
  %p = phi i1 [ true, %a ], [ false, %b ]
  %q = phi i1 [ false, %a ], [ true, %b ]
  %less = icmp slt i1 %p, %q
  br i1 %less, label %yes, label %no
yes:
  %x = load volatile i32, ptr @seen, align 4
  ret i32 %x
no:
  %y = load volatile i32, ptr @seen, align 4
  %z = add i32 %y, 10
  ret i32 %z
}

define internal i32 @rounds() noinline {
entry:
  %flag = alloca i1, align 1
  store i1 false, ptr %flag, align 1
  br label %loop
loop:
  %n = phi i32 [ 0, %entry ], [ %n.next, %next ]
  %f = load i1, ptr %flag, align 1
  %go = icmp ne i1 %f, true
  br i1 %go, label %next, label %done
next:
  %n.next = add i32 %n, 1
  %g = load i1, ptr %flag, align 1
  %h = add i1 %g, true
  store i1 %h, ptr %flag, align 1
  br label %loop
done:
  ret i32 %n
}

define i32 @main() {
  %a = call i32 @chosen(i32 7)
  %a.ok = icmp eq i32 %a, 1
  br i1 %a.ok, label %second, label %bad1
second:
  %b = call i32 @chosen(i32 8)
  %b.ok = icmp eq i32 %b, 12
  br i1 %b.ok, label %third, label %bad2
third:
  %c = call i32 @rounds()
  %c.ok = icmp eq i32 %c, 1
  br i1 %c.ok, label %good, label %bad3
good:
  ret i32 0
bad1:
  ret i32 1
bad2:
  ret i32 2
bad3:
  ret i32 3
}
