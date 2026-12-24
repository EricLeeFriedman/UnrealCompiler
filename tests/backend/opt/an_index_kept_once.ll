; An index of 32 bits that is kept from round to round with zeros above it as well: one number does for both. What
; comes in is not always the same on the two, and then they stay two.
target triple = "x86_64-pc-windows-msvc"

@keys = internal global [16 x i64] zeroinitializer, align 16
@values = internal global [16 x i32] zeroinitializer, align 16

define i32 @find(i64 %key, i32 %mask) noinline {
entry:
  %hash = mul i64 %key, -7046029254386353131
  %top = lshr i64 %hash, 60
  %slot = trunc i64 %top to i32
  %index = and i64 %top, 4294967295
  %p = getelementptr inbounds [16 x i64], ptr @keys, i64 0, i64 %index
  %first = load i64, ptr %p, align 8
  %none = icmp eq i64 %first, 0
  br i1 %none, label %out, label %look
look:
  %s = phi i32 [ %slot, %entry ], [ %s.next, %step ]
  %w = phi i64 [ %index, %entry ], [ %w.next, %step ]
  %k = phi i64 [ %first, %entry ], [ %k.next, %step ]
  %same = icmp eq i64 %k, %key
  br i1 %same, label %out, label %step
step:
  %one = add i32 %s, 1
  %s.next = and i32 %one, %mask
  %w.next = zext i32 %s.next to i64
  %q = getelementptr inbounds [16 x i64], ptr @keys, i64 0, i64 %w.next
  %k.next = load i64, ptr %q, align 8
  %end = icmp eq i64 %k.next, 0
  br i1 %end, label %out, label %look
out:
  %at = phi i64 [ %index, %entry ], [ %w, %look ], [ %w.next, %step ]
  %v = getelementptr inbounds [16 x i32], ptr @values, i64 0, i64 %at
  %r = load i32, ptr %v, align 4
  ret i32 %r
}

; The wide one starts elsewhere, or takes another step.
define i64 @two_numbers(i32 %n, i64 %start) noinline {
entry:
  %low = trunc i64 %start to i32
  br label %loop
loop:
  %a = phi i32 [ %low, %entry ], [ %a.next, %loop ]
  %b = phi i64 [ %start, %entry ], [ %b.next, %loop ]
  %c = phi i64 [ 0, %entry ], [ %c.next, %loop ]
  %i = phi i32 [ 0, %entry ], [ %i.next, %loop ]
  %sum = phi i64 [ 0, %entry ], [ %sum.next, %loop ]
  %a.next = add i32 %a, 1
  %b.next = zext i32 %a.next to i64
  %c.step = add i32 %a, 2
  %c.next = zext i32 %c.step to i64
  %x = add i64 %sum, %b
  %sum.next = add i64 %x, %c
  %i.next = add i32 %i, 1
  %more = icmp ult i32 %i.next, %n
  br i1 %more, label %loop, label %done
done:
  ret i64 %sum.next
}

define i32 @main() {
entry:
  br label %fill
fill:
  %i = phi i64 [ 0, %entry ], [ %i.next, %fill ]
  %k = add i64 %i, 1
  %p = getelementptr inbounds [16 x i64], ptr @keys, i64 0, i64 %i
  store i64 %k, ptr %p, align 8
  %n = trunc i64 %k to i32
  %v = mul i32 %n, 10
  %q = getelementptr inbounds [16 x i32], ptr @values, i64 0, i64 %i
  store i32 %v, ptr %q, align 4
  %i.next = add i64 %i, 1
  %more = icmp ult i64 %i.next, 15
  br i1 %more, label %fill, label %ask
ask:
  %a = call i32 @find(i64 7, i32 15)
  %a.wrong = icmp ne i32 %a, 70
  %b = call i32 @find(i64 100, i32 15)
  %b.wrong = icmp ne i32 %b, 0
  ; b: 2^32+5, 6, 7; c: 0, 7, 8
  %c = call i64 @two_numbers(i32 3, i64 4294967301)
  %c.wrong = icmp ne i64 %c, 4294967329
  %1 = or i1 %a.wrong, %b.wrong
  %2 = or i1 %1, %c.wrong
  %r = zext i1 %2 to i32
  ret i32 %r
}
