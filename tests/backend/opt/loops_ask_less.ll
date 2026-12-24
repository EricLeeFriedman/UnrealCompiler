; What the loops of containers ask in each round: whether two GUIDs are the same, whether a counter is down to nothing, which word of a
; bit array is the first with a bit set.
; Four numbers next to each other are compared as two, also where one side was loaded before the loop.
; want: %v\d+ = load i64, ptr %v\d+, align 4\n(.*\n)*?.* = phi (.*\n)*?.* = load i64, ptr %v\d+, align 4
; count 4: = load i64, ptr %v\d+, align 4
; Not where a store may come between them.
; want: define i1 @written_between(.*\n)*?.*load i32(.*\n)*?.*store i32 7(.*\n)*?.*load i32
; Of a counter and its step only the step is asked about.
; want: (%v\d+) = add i32 %v\d+, -1\n.* = icmp ne i32 \1, 0
; The number of the word is made narrow after the loop, on both ways out.
; want: define i32 @first_word(.*\n)*?.*phi i64(.*\n)*?.* = add nsw i64 (.*\n)*?.*br i1(.*\n)*?.* = trunc i64 (.*\n)*?.* = trunc i64
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@ids = global [12 x i32] [i32 1, i32 2, i32 3, i32 4, i32 1, i32 2, i32 -3, i32 4, i32 5, i32 2, i32 3, i32 4], align 4
@words = global [5 x i32] [i32 0, i32 0, i32 0, i32 6, i32 0], align 4

define i32 @find_id(ptr %key, ptr %ids, i32 %count) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %other ]
  %w = sext i32 %i to i64
  %at = getelementptr inbounds [4 x i32], ptr %ids, i64 %w
  %a0 = load i32, ptr %at, align 4
  %k0 = load i32, ptr %key, align 4
  %x0 = xor i32 %a0, %k0
  %pa1 = getelementptr inbounds i8, ptr %at, i64 4
  %a1 = load i32, ptr %pa1, align 4
  %pk1 = getelementptr inbounds i8, ptr %key, i64 4
  %k1 = load i32, ptr %pk1, align 4
  %x1 = xor i32 %a1, %k1
  %o1 = or i32 %x0, %x1
  %pa2 = getelementptr inbounds i8, ptr %at, i64 8
  %a2 = load i32, ptr %pa2, align 4
  %pk2 = getelementptr inbounds i8, ptr %key, i64 8
  %k2 = load i32, ptr %pk2, align 4
  %x2 = xor i32 %a2, %k2
  %o2 = or i32 %o1, %x2
  %pa3 = getelementptr inbounds i8, ptr %at, i64 12
  %a3 = load i32, ptr %pa3, align 4
  %pk3 = getelementptr inbounds i8, ptr %key, i64 12
  %k3 = load i32, ptr %pk3, align 4
  %x3 = xor i32 %a3, %k3
  %o3 = or i32 %o2, %x3
  %same = icmp eq i32 %o3, 0
  br i1 %same, label %found, label %other
other:
  %next = add i32 %i, 1
  %more = icmp ne i32 %next, %count
  br i1 %more, label %loop, label %none
found:
  ret i32 %i
none:
  ret i32 -1
}

define i1 @written_between(ptr %a, ptr %b, ptr %c) noinline {
  %a0 = load i32, ptr %a, align 4
  store i32 7, ptr %c, align 4
  %pa = getelementptr inbounds i8, ptr %a, i64 4
  %a1 = load i32, ptr %pa, align 4
  %b0 = load i32, ptr %b, align 4
  %pb = getelementptr inbounds i8, ptr %b, i64 4
  %b1 = load i32, ptr %pb, align 4
  %x0 = xor i32 %a0, %b0
  %x1 = xor i32 %a1, %b1
  %o = or i32 %x0, %x1
  %r = icmp eq i32 %o, 0
  ret i1 %r
}

declare i32 @putchar(i32)

define i32 @count_down(i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ %n, %entry ], [ %next, %loop ]
  %c = call i32 @putchar(i32 46)
  %last = icmp ne i32 %i, 1
  %next = add nsw i32 %i, -1
  br i1 %last, label %loop, label %done
done:
  ret i32 %c
}

define i32 @first_word(ptr %words, i32 %last) noinline {
entry:
  %most = sext i32 %last to i64
  br label %loop
loop:
  %i = phi i64 [ -1, %entry ], [ %next, %look ]
  %bits = phi i32 [ 5, %entry ], [ -1, %look ]
  %next = add nsw i64 %i, 1
  %index = trunc i64 %next to i32
  %past = icmp sgt i64 %next, %most
  br i1 %past, label %none, label %look
look:
  %at = getelementptr i32, ptr %words, i64 %next
  %word = load i32, ptr %at, align 4
  %empty = icmp eq i32 %word, 0
  br i1 %empty, label %loop, label %some
none:
  %n = add i32 %index, %bits
  ret i32 %n
some:
  %r = mul i32 %index, 100
  ret i32 %r
}

define i32 @main() {
  %a = call i32 @find_id(ptr getelementptr (i8, ptr @ids, i64 32), ptr @ids, i32 3)
  %b = call i32 @find_id(ptr getelementptr (i8, ptr @ids, i64 4), ptr @ids, i32 3)
  %c = call i32 @count_down(i32 3)
  %d = call i32 @first_word(ptr @words, i32 4)
  %e = call i32 @first_word(ptr @words, i32 2)
  %f = call i1 @written_between(ptr @ids, ptr getelementptr (i8, ptr @ids, i64 16), ptr getelementptr (i8, ptr @ids, i64 4))
  %a1 = xor i32 %a, 2
  %b1 = xor i32 %b, -1
  %c1 = xor i32 %c, 46
  %d1 = xor i32 %d, 300
  %e1 = xor i32 %e, 2
  %f1 = zext i1 %f to i32
  %r1 = or i32 %a1, %b1
  %r2 = or i32 %c1, %d1
  %r3 = or i32 %e1, %f1
  %r4 = or i32 %r1, %r2
  %r5 = or i32 %r3, %r4
  %n = icmp ne i32 %r5, 0
  %r = zext i1 %n to i32
  ret i32 %r
}
