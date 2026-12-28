; expect: 0
; optimized bytes 1: 85c075de
; Looking up in a table by hand: on past what is there but not what is looked for, with a call that is asked last. What it answers
; goes back into the loop with one jump, not past another.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@starts = internal global [8 x i32] [i32 0, i32 5, i32 9, i32 13, i32 21, i32 0, i32 0, i32 0], align 16
@lengths = internal global [8 x i32] [i32 0, i32 4, i32 3, i32 4, i32 4, i32 0, i32 0, i32 0], align 16

define internal i32 @differs(i32 %a, i32 %b) noinline {
  %r = xor i32 %a, %b
  ret i32 %r
}

define internal i32 @find(ptr %starts, ptr %lengths, i32 %from, i32 %length, i32 %name) noinline {
entry:
  br label %head
head:
  %slot = phi i32 [ %from, %entry ], [ %on, %other ]
  %w = zext i32 %slot to i64
  %p = getelementptr i32, ptr %starts, i64 %w
  %start = load volatile i32, ptr %p, align 4
  %none = icmp eq i32 %start, 0
  br i1 %none, label %out, label %longer
longer:
  %q = getelementptr i32, ptr %lengths, i64 %w
  %l = load volatile i32, ptr %q, align 4
  %same = icmp eq i32 %l, %length
  br i1 %same, label %asks, label %other
asks:
  %d = call i32 @differs(i32 %start, i32 %name)
  %is = icmp eq i32 %d, 0
  br i1 %is, label %out, label %other
other:
  %n = add i32 %slot, 1
  %on = and i32 %n, 7
  br label %head
out:
  ret i32 %slot
}

define i32 @main() {
  %a = call i32 @find(ptr @starts, ptr @lengths, i32 1, i32 4, i32 21)
  %a1 = icmp ne i32 %a, 4
  %b = call i32 @find(ptr @starts, ptr @lengths, i32 2, i32 4, i32 6)
  %b1 = icmp ne i32 %b, 5
  %c = call i32 @find(ptr @starts, ptr @lengths, i32 1, i32 4, i32 5)
  %c1 = icmp ne i32 %c, 1
  %a2 = zext i1 %a1 to i32
  %b2 = select i1 %b1, i32 2, i32 0
  %c2 = select i1 %c1, i32 4, i32 0
  %d = or i32 %a2, %b2
  %r = or i32 %d, %c2
  ret i32 %r
}
