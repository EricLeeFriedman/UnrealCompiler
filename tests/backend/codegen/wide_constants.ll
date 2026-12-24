; expect: 0
; A constant that needs all 64 bits, with what is used again after it, with what is in memory, and in a loop.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@four = internal global [4 x i64] [i64 1, i64 -2, i64 3, i64 81985529216486895], align 16

define internal i64 @once(i64 %a) noinline {
  %x = mul i64 %a, -7046029254386353131
  ret i64 %x
}

define internal i64 @again(i64 %a) noinline {
  %x = mul i64 -7046029254386353131, %a
  %y = xor i64 %x, 1311768467463790320
  %z = and i64 %a, 1085102592571150095
  %w = or i64 %z, 4611686018427387904
  %s = add i64 %y, %w
  %t = add i64 %s, %a
  ret i64 %t
}

; The register of the address may be that of the result.
define internal i64 @loaded(ptr %p, i64 %at) noinline {
  %q = getelementptr inbounds i64, ptr %p, i64 %at
  %v = load i64, ptr %q, align 8
  %x = mul i64 %v, -7046029254386353131
  ret i64 %x
}

define internal i64 @loaded_and(ptr %p) noinline {
  %v = load i64, ptr %p, align 8
  %x = and i64 %v, 1085102592571150095
  %none = icmp eq i64 %x, 0
  %r = select i1 %none, i64 5, i64 %x
  ret i64 %r
}

define internal i64 @loop(i64 %n) noinline {
entry:
  br label %next
next:
  %i = phi i64 [ 0, %entry ], [ %j, %next ]
  %h = phi i64 [ -3750763034362895579, %entry ], [ %m, %next ]
  %x = xor i64 %h, %i
  %m = mul i64 %x, 1099511628211
  %j = add i64 %i, 1
  %more = icmp ult i64 %j, %n
  br i1 %more, label %next, label %end
end:
  ret i64 %m
}

define i32 @main() {
  %a = call i64 @once(i64 3)
  %b = call i64 @again(i64 12345678901234567)
  %c = call i64 @loaded(ptr @four, i64 1)
  %d = call i64 @loaded_and(ptr getelementptr inbounds (i8, ptr @four, i64 24))
  %e = call i64 @loop(i64 10)
  %a1 = icmp ne i64 %a, -2691343689449507777
  %b1 = icmp ne i64 %b, -4560526123208106127
  %c1 = icmp ne i64 %c, -4354685564936845354
  %d1 = icmp ne i64 %d, 72907546742689039
  %e1 = icmp ne i64 %e, -7493756954897988238
  %a2 = zext i1 %a1 to i32
  %b2 = select i1 %b1, i32 2, i32 0
  %c2 = select i1 %c1, i32 4, i32 0
  %d2 = select i1 %d1, i32 8, i32 0
  %e2 = select i1 %e1, i32 16, i32 0
  %s1 = or i32 %a2, %b2
  %s2 = or i32 %c2, %d2
  %s3 = or i32 %s1, %s2
  %s4 = or i32 %s3, %e2
  ret i32 %s4
}
