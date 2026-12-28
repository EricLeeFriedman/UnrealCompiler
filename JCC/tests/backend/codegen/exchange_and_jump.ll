; expect: 0
; A compare-and-exchange whose success only the next jump asks for goes there in the flags: with numbers written for the
; blocks after it on one way or both, in a loop, and beside another use of the success, which needs it as a number.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@place = internal global i32 5, align 4

; As a shared pointer is made of a weak one.
define internal i1 @one_more(ptr %p) noinline {
entry:
  %first = load atomic i32, ptr %p monotonic, align 4
  br label %next
next:
  %c = phi i32 [ %first, %entry ], [ %found, %again ]
  %none = icmp eq i32 %c, 0
  br i1 %none, label %end, label %try
try:
  %more = add i32 %c, 1
  %x = cmpxchg weak ptr %p, i32 %c, i32 %more monotonic monotonic, align 4
  %found = extractvalue { i32, i1 } %x, 0
  %ok = extractvalue { i32, i1 } %x, 1
  br i1 %ok, label %end, label %again
again:
  br label %next
end:
  %r = phi i1 [ false, %next ], [ true, %try ]
  ret i1 %r
}

; Zeroes are written on one way, which may not touch the flags.
define internal i64 @numbers(ptr %p, i32 %e, i32 %d, i64 %a) noinline {
entry:
  %x = cmpxchg ptr %p, i32 %e, i32 %d seq_cst seq_cst, align 4
  %ok = extractvalue { i32, i1 } %x, 1
  br i1 %ok, label %yes, label %end
yes:
  %b = mul i64 %a, 3
  br label %end
end:
  %r = phi i64 [ 0, %entry ], [ %b, %yes ]
  %s = phi i64 [ 7, %entry ], [ %a, %yes ]
  %t = add i64 %r, %s
  ret i64 %t
}

define internal i64 @also_a_number(ptr %p, i32 %e, i32 %d) noinline {
entry:
  %x = cmpxchg ptr %p, i32 %e, i32 %d seq_cst seq_cst, align 4
  %ok = extractvalue { i32, i1 } %x, 1
  %n = zext i1 %ok to i64
  br i1 %ok, label %yes, label %end
yes:
  store i32 %e, ptr %p, align 4
  br label %end
end:
  %r = phi i64 [ 10, %entry ], [ 20, %yes ]
  %t = add i64 %r, %n
  ret i64 %t
}

define i32 @main() {
  %a = call i1 @one_more(ptr @place)
  %v = load i32, ptr @place, align 4
  %a1 = icmp ne i32 %v, 6
  %a2 = xor i1 %a, true
  %b = call i64 @numbers(ptr @place, i32 6, i32 9, i64 100)
  %b1 = icmp ne i64 %b, 400
  %c = call i64 @numbers(ptr @place, i32 6, i32 8, i64 100)
  %c1 = icmp ne i64 %c, 7
  %d = call i64 @also_a_number(ptr @place, i32 9, i32 0)
  %d1 = icmp ne i64 %d, 21
  %e = call i64 @also_a_number(ptr @place, i32 1, i32 0)
  %e1 = icmp ne i64 %e, 10
  store i32 0, ptr @place, align 4
  %f = call i1 @one_more(ptr @place)
  %x1 = or i1 %a1, %a2
  %x2 = or i1 %b1, %c1
  %x3 = or i1 %d1, %e1
  %x4 = or i1 %x1, %x2
  %x5 = or i1 %x3, %f
  %x6 = or i1 %x4, %x5
  %r = zext i1 %x6 to i32
  ret i32 %r
}
