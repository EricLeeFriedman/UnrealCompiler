; Whether an exchange was made is asked of the exchange, not found out again by a comparison; and "a == b ? a : b" is b.
; count 1: icmp eq
; gone: select
; count 2: extractvalue .*, 1$
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@count = internal global i32 3

; Adds one unless there is none.
define internal i32 @one_more(ptr %p) noinline {
entry:
  %first = load atomic i32, ptr %p monotonic, align 4
  br label %again
again:
  %expected = phi i32 [ %first, %entry ], [ %next, %tried ]
  %none = icmp eq i32 %expected, 0
  br i1 %none, label %no, label %try
try:
  %more = add i32 %expected, 1
  %pair = cmpxchg ptr %p, i32 %expected, i32 %more seq_cst seq_cst, align 4
  %found = extractvalue { i32, i1 } %pair, 0
  %same = icmp eq i32 %found, %expected
  br label %tried
tried:
  %next = select i1 %same, i32 %expected, i32 %found
  br i1 %same, label %yes, label %again
yes:
  ret i32 1
no:
  ret i32 0
}

; The same with the operands turned around.
define internal i32 @swap(ptr %p, i32 %old, i32 %new) noinline {
  %pair = cmpxchg weak ptr %p, i32 %old, i32 %new acq_rel monotonic, align 4
  %found = extractvalue { i32, i1 } %pair, 0
  %same = icmp eq i32 %old, %found
  %r = zext i1 %same to i32
  ret i32 %r
}

define internal i32 @other(i32 %a, i32 %b) noinline {
  %e = icmp ne i32 %a, %b
  %r = select i1 %e, i32 %a, i32 %b
  ret i32 %r
}

define i32 @main() {
  %a = call i32 @one_more(ptr @count)
  %v = load i32, ptr @count
  %b = call i32 @swap(ptr @count, i32 4, i32 0)
  %c = call i32 @swap(ptr @count, i32 4, i32 9)
  %d = call i32 @one_more(ptr @count)
  %e = call i32 @other(i32 7, i32 8)
  %f = call i32 @other(i32 6, i32 6)
  %w = load i32, ptr @count
  %a1 = mul i32 %a, 1
  %b1 = mul i32 %b, 2
  %c1 = mul i32 %c, 4
  %d1 = mul i32 %d, 8
  %s1 = or i32 %a1, %b1
  %s2 = or i32 %s1, %c1
  %s3 = or i32 %s2, %d1
  %t1 = mul i32 %v, 16
  %t2 = add i32 %s3, %t1
  %t3 = mul i32 %e, 256
  %t4 = add i32 %t2, %t3
  %t5 = mul i32 %f, 4096
  %t6 = add i32 %t4, %t5
  %t7 = add i32 %t6, %w
  %bad = icmp ne i32 %t7, 26435
  %r = zext i1 %bad to i32
  ret i32 %r
}
