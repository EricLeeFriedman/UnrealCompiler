; What a set of numbered elements does all the time: which word and bit an index is, the chain of a bucket, whose loop ends at
; the index that stands for none, and the number of buckets, a power of two.
; gone: srem
; want: @set_bit.*\n(?:.*\n)*?.*sdiv i32 .*, 32\n(?:.*\n)*?.*shl i32 1, 
; count 2: sdiv i32
; want: @find.*\n(?:.*\n)*?.*icmp eq i32 %v[0-9]+, -1\n(?:.*\n)*?.*icmp eq i32 %v[0-9]+, -1\n
; count 2: icmp eq i32 %v[0-9]+, -1
; want: @buckets.*\n(?:.*\n)*?.*xor i64 %v[0-9]+, 63
; want: @both.*\n(?:.*\n)*?.*shl i32 .*, 5
; gone: shl i32 0
target triple = "x86_64-pc-windows-msvc"
declare i64 @llvm.ctlz.i64(i64, i1)
@words = internal global [3 x i32] [i32 0, i32 6, i32 0], align 4
@next = internal global [4 x i32] [i32 2, i32 -1, i32 3, i32 1], align 4
define internal void @set_bit(i32 %i, i1 %to) noinline {
  %w = sdiv i32 %i, 32
  %b = srem i32 %i, 32
  %x = sext i32 %w to i64
  %p = getelementptr i32, ptr @words, i64 %x
  %v = load i32, ptr %p
  %mask = shl i32 1, %b
  %not = xor i32 %mask, -1
  %kept = and i32 %v, %not
  %none = shl i32 0, %b
  %r = or i32 %kept, %none
  store i32 %r, ptr %p
  ret void
}
define internal i32 @find(i32 %first, i32 %key) noinline {
  %none = icmp eq i32 %first, -1
  br i1 %none, label %missing, label %loop
loop:
  %i = phi i32 [ %first, %0 ], [ %after, %more ]
  %same = icmp eq i32 %i, %key
  br i1 %same, label %found, label %more
more:
  %x = sext i32 %i to i64
  %p = getelementptr i32, ptr @next, i64 %x
  %after = load i32, ptr %p
  %end = icmp eq i32 %after, -1
  br i1 %end, label %missing, label %loop
found:
  %is = icmp ne i32 %i, -1
  br i1 %is, label %yes, label %missing
yes:
  %r = add i32 %i, 100
  ret i32 %r
missing:
  ret i32 7
}
define internal i32 @buckets(i64 %n) noinline {
  %odd = or i64 %n, 1
  %zeroes = call i64 @llvm.ctlz.i64(i64 %odd, i1 true)
  %log = sub i64 63, %zeroes
  %by = trunc i64 %log to i32
  %r = shl i32 1, %by
  ret i32 %r
}
define internal i32 @both(i32 %i) noinline {
  %b = srem i32 %i, 32
  %left = srem i32 %i, 32
  %up = mul i32 %b, 3
  %is = icmp eq i32 %left, 0
  %by = sub i32 32, %b
  %tail = lshr i32 -1, %by
  %r = select i1 %is, i32 5, i32 %tail
  %s = add i32 %r, %up
  ret i32 %s
}
define i32 @main() {
  call void @set_bit(i32 34, i1 false)
  %p = getelementptr i32, ptr @words, i64 1
  %w = load i32, ptr %p
  %f = call i32 @find(i32 0, i32 1)
  %g = call i32 @find(i32 -1, i32 1)
  %h = call i32 @find(i32 0, i32 9)
  %n = call i32 @buckets(i64 40)
  %x = call i32 @both(i32 67)
  %y = call i32 @both(i32 64)
  %w1 = sub i32 %w, 2
  %f1 = sub i32 %f, 101
  %g1 = sub i32 %g, 7
  %h1 = sub i32 %h, 7
  %n1 = sub i32 %n, 32
  %x1 = sub i32 %x, 16
  %y1 = sub i32 %y, 5
  %r1 = or i32 %w1, %f1
  %r2 = or i32 %g1, %h1
  %r3 = or i32 %n1, %x1
  %r4 = or i32 %r1, %r2
  %r5 = or i32 %r3, %y1
  %r = or i32 %r4, %r5
  ret i32 %r
}
